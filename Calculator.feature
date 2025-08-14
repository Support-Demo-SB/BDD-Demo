Feature: Shopping Cart
  As an online shopper
  I want to add and remove items from my shopping cart
  So that I can manage my purchases before checkout

  Scenario Outline: Add items to the shopping cart <item> & <quantity>
    Given I have an empty shopping cart
    When I add <quantity> <item> to the cart
    Then the cart should contain <total_items> items

    Examples:
      | item     | quantity | total_items |
      | apples   | 3        | 3           |
      | bananas  | 2        | 2           |
      | oranges  | 5        | 5           |

  Scenario Outline: Remove items from the shopping cart <item> & <quantity>
    Given I have a shopping cart with items
    When I remove <quantity> <item> from the cart
    Then the cart should contain <remaining_items> items

    Examples:
      | item     | quantity | remaining_items |
      | apples   | 1        | 2               |
      | bananas  | 2        | 0               |
      | oranges  | 3        | 2               |

  Scenario Outline: Calculate total cost of items in the shopping cart
    Given I have a shopping cart with items
    When I calculate the total price
    Then the result should be <total_cost>

    Examples:
      | item     | quantity | price_per_item | total_cost |
      | apples   | 3        | 2              | 6          |
      | bananas  | 4        | 1.5            | 6          |
      | oranges  | 2        | 3              | 6          |
