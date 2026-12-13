import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文节选
第七条（节选）　市、县（市）、南岳区人民政府应当通过组织建设、购买服务或者其他方式合理设置犬只留检场所，用于接收、检验和处置扣留犬、没收犬、遗弃犬、走失犬、送交犬、无主犬。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92fda7f46466_7 : Rule :=
  ⟨"市、县（市）、南岳区人民政府", "市、县（市）、南岳区人民政府", "", "通过组织建设、购买服务或者其他方式合理设置犬只留检场所，用于接收、检验和处置扣留犬、没收犬、遗弃犬、走失犬、送交犬、无主犬", .duty⟩
theorem rule_92fda7f46466_7 (e : Evidence) :
    review check_92fda7f46466_7 e = outcome check_92fda7f46466_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_92fda7f46466_7.context = .yes ∧ e.party check_92fda7f46466_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92fda7f46466_7.action = .yes ∧ qualification check_92fda7f46466_7 e = .yes :=
  review_iff check_92fda7f46466_7 e
example : tests check_92fda7f46466_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第八条（节选）　施工单位在装饰装修施工时，应当符合本条第一款的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0fa6217eeb6c_8 : Rule :=
  ⟨"施工单位在装饰装修施工时，", "本分句依上下文确定的适用主体", "", "符合本条第一款的规定", .duty⟩
theorem rule_0fa6217eeb6c_8 (e : Evidence) :
    review check_0fa6217eeb6c_8 e = outcome check_0fa6217eeb6c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fa6217eeb6c_8.context = .yes ∧ e.party check_0fa6217eeb6c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fa6217eeb6c_8.action = .yes ∧ qualification check_0fa6217eeb6c_8 e = .yes :=
  review_iff check_0fa6217eeb6c_8 e
example : tests check_0fa6217eeb6c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十三条（节选）　携带犬只出户应当用犬绳牵引犬只，为犬只佩戴犬牌、嘴套。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f325bef89f7_13 : Rule :=
  ⟨"携带犬只出户", "本分句依上下文确定的适用主体", "", "用犬绳牵引犬只，为犬只佩戴犬牌、嘴套", .duty⟩
theorem rule_5f325bef89f7_13 (e : Evidence) :
    review check_5f325bef89f7_13 e = outcome check_5f325bef89f7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f325bef89f7_13.context = .yes ∧ e.party check_5f325bef89f7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f325bef89f7_13.action = .yes ∧ qualification check_5f325bef89f7_13 e = .yes :=
  review_iff check_5f325bef89f7_13 e
example : tests check_5f325bef89f7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十五条（节选）　学校、医院、宾馆、饭店、单位食堂、集贸市场、食品生产经营场所、建筑工地、公共厕所、废品收购贮存点、垃圾中转站、垃圾处理场等容易孳生病媒生物场所的经营管理者或者开办者应当建立健全病媒生物预防控制制度，确定专人负责病媒生物预防控制工作，并设置相应的病媒生物预防控制设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f325bef89f7_15 : Rule :=
  ⟨"学校、医院、宾馆、饭店、单位食堂、集贸市场、食品生产经营场所、建筑工地、公共厕所、废品收购贮存点、垃圾中转站、垃圾处理场等容易孳生病媒生物场所的经营管理者或者开办者", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，确定专人负责病媒生物预防控制工作，并设置相应的病媒生物预防控制设施", .duty⟩
theorem rule_5f325bef89f7_15 (e : Evidence) :
    review check_5f325bef89f7_15 e = outcome check_5f325bef89f7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f325bef89f7_15.context = .yes ∧ e.party check_5f325bef89f7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f325bef89f7_15.action = .yes ∧ qualification check_5f325bef89f7_15 e = .yes :=
  review_iff check_5f325bef89f7_15 e
example : tests check_5f325bef89f7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
