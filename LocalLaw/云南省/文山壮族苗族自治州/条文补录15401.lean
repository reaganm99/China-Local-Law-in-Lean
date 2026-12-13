import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第十六条（节选）　禁止携犬进入下列场所：（一）党政机关、事业单位等办公场所；（二）学校、幼儿园和医院等教育医疗场所；（三）博物馆、图书馆、科技馆、影剧院、体育场馆等文化体育场所和青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所；（四）烈士陵园、革命教育基地等场所；（五）超市、商场、餐饮、候车室、候机室等公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_448475a3e855_16 : Rule :=
  ⟨"禁止携犬进入下列场所：", .prohibited, ["党政机关、事业单位等办公场所", "学校、幼儿园和医院等教育医疗场所", "博物馆、图书馆、科技馆、影剧院、体育场馆等文化体育场所和青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所", "烈士陵园、革命教育基地等场所", "超市、商场、餐饮、候车室、候机室等公共场所"]⟩
theorem rule_448475a3e855_16 (e : Evidence) :
    confirmed check_448475a3e855_16 e = true ↔ e.sameCase = true ∧ e.common check_448475a3e855_16.head = .yes ∧
      (∃ s ∈ check_448475a3e855_16.items, matched check_448475a3e855_16 e s = true) ∧
      (requiresAll check_448475a3e855_16.mode = true → ∀ s ∈ check_448475a3e855_16.items, accounted check_448475a3e855_16 e s = true) :=
  confirmed_iff check_448475a3e855_16 e
set_option maxRecDepth 4096 in
example : tests check_448475a3e855_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
