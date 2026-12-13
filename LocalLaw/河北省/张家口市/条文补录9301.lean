import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第二十四条（节选）　张家口堡保护范围内行业导向以弘扬历史文化、传承本地特色为引导方向，鼓励、支持单位和个人依法从事以下活动：（一）开设特色主题博物馆、艺术馆、工艺大师或者名人工作室，设立张家口历史名人、文化研究基地，开展民间工艺品交易、展示等活动；（二）传承、弘扬张家口本土民间传统工艺以及老行当、老手艺；（三）宣传、推广张家口特产、技艺和文化；（四）宣传、推广张家口本地特色小吃；（五）组织、开展张家口地方特色文艺活动、传统民俗节庆；（六）发展特色文创、民俗客栈、书舍、茶室等特色文旅产业；（七）其他有利于张家口堡保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_31bb5a12b321_24 : Rule :=
  ⟨"张家口堡保护范围内行业导向以弘扬历史文化、传承本地特色为引导方向，鼓励、支持单位和个人依法从事以下活动：", .support, ["开设特色主题博物馆、艺术馆、工艺大师或者名人工作室，设立张家口历史名人、文化研究基地，开展民间工艺品交易、展示等活动", "传承、弘扬张家口本土民间传统工艺以及老行当、老手艺", "宣传、推广张家口特产、技艺和文化", "宣传、推广张家口本地特色小吃", "组织、开展张家口地方特色文艺活动、传统民俗节庆", "发展特色文创、民俗客栈、书舍、茶室等特色文旅产业", "其他有利于张家口堡保护和历史文化传承、传播的活动"]⟩
theorem rule_31bb5a12b321_24 (i : Nat) (e : Evidence) :
    review check_31bb5a12b321_24 i e = positive check_31bb5a12b321_24.mode ↔
    e.scope check_31bb5a12b321_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31bb5a12b321_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31bb5a12b321_24 i e
example : tests check_31bb5a12b321_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第九条（节选）　倡导下列文明健康、绿色环保的生活方式：（一）节约食物，合理消费，遵守用餐礼仪，使用公筷公勺；（二）低碳生活，节约水、电、油、气等资源；（三）绿色出行，优先选择步行、骑行或者乘坐公共交通工具；（四）崇尚科学，反对封建迷信及其他低俗活动，抵制非法宗教活动；（五）移风易俗，文明节俭操办婚丧祭贺事宜；（六）积极参与全民阅读、全民健身等活动；（七）其他文明健康、绿色环保的生活方式。
按项核对政策支持
-/
def check_29ecb65061d1_9 : Rule :=
  ⟨"倡导下列文明健康、绿色环保的生活方式：", .support, ["节约食物，合理消费，遵守用餐礼仪，使用公筷公勺", "低碳生活，节约水、电、油、气等资源", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具", "崇尚科学，反对封建迷信及其他低俗活动，抵制非法宗教活动", "移风易俗，文明节俭操办婚丧祭贺事宜", "积极参与全民阅读、全民健身等活动", "其他文明健康、绿色环保的生活方式"]⟩
theorem rule_29ecb65061d1_9 (i : Nat) (e : Evidence) :
    review check_29ecb65061d1_9 i e = positive check_29ecb65061d1_9.mode ↔
    e.scope check_29ecb65061d1_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29ecb65061d1_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29ecb65061d1_9 i e
example : tests check_29ecb65061d1_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
