import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第八条（节选）　从事校外托管服务应当符合下列要求：（一）依法开展经营主体或者民办非企业单位登记；（二）服务场所、设施符合消防、建筑、卫生、食品经营、食品安全法律、法规和本条例要求的相关条件；（三）有符合相关条件并与开办规模相适应的从业人员；（四）法律、法规规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_058ec2872ee9_8 : Rule :=
  ⟨"从事校外托管服务应当符合下列要求：", .duty, ["依法开展经营主体或者民办非企业单位登记", "服务场所、设施符合消防、建筑、卫生、食品经营、食品安全法律、法规和本条例要求的相关条件", "有符合相关条件并与开办规模相适应的从业人员", "法律、法规规定的其他条件"]⟩
theorem rule_058ec2872ee9_8 (e : Evidence) :
    confirmed check_058ec2872ee9_8 e = true ↔ e.sameCase = true ∧ e.common check_058ec2872ee9_8.head = .yes ∧
      (∃ s ∈ check_058ec2872ee9_8.items, matched check_058ec2872ee9_8 e s = true) ∧
      (requiresAll check_058ec2872ee9_8.mode = true → ∀ s ∈ check_058ec2872ee9_8.items, accounted check_058ec2872ee9_8 e s = true) :=
  confirmed_iff check_058ec2872ee9_8 e
set_option maxRecDepth 4096 in
example : tests check_058ec2872ee9_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第三十九条（节选）　樟江流域内县级人民政府有关部门工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，有下列行为之一的，由本级人民政府责令改正，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）不严格执行经自治州、流域内县人民政府批准的有关樟江流域开发、利用、保护规划，擅自调整规划的；（二）不符合行政许可条件准予行政许可的；（三）不履行监测职责或者发布虚假监测信息的；（四）对集中式饮用水水源保护区管理不严，造成水源污染事故的。
连续编号分项核对·择一事由的触发
-/
def check_8afa5423811a_39 : Rule :=
  ⟨"樟江流域内县级人民政府有关部门工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，有下列行为之一的，由本级人民政府责令改正，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：", .reason, ["不严格执行经自治州、流域内县人民政府批准的有关樟江流域开发、利用、保护规划，擅自调整规划的", "不符合行政许可条件准予行政许可的", "不履行监测职责或者发布虚假监测信息的", "对集中式饮用水水源保护区管理不严，造成水源污染事故的"]⟩
theorem rule_8afa5423811a_39 (e : Evidence) :
    confirmed check_8afa5423811a_39 e = true ↔ e.sameCase = true ∧ e.common check_8afa5423811a_39.head = .yes ∧
      (∃ s ∈ check_8afa5423811a_39.items, matched check_8afa5423811a_39 e s = true) ∧
      (requiresAll check_8afa5423811a_39.mode = true → ∀ s ∈ check_8afa5423811a_39.items, accounted check_8afa5423811a_39 e s = true) :=
  confirmed_iff check_8afa5423811a_39 e
set_option maxRecDepth 4096 in
example : tests check_8afa5423811a_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黔南布依族苗族自治州水书文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
原文节选
第十八条（节选）　水书文化代表性项目的代表性传承人应当履行下列义务：（一）从事水书文化传承、技艺展示、艺术创作等活动;（二）培养水书文化传承人、推广水族语言文字;（三）依法收藏、保存或者展示有关水书文化原始资料、实物;（四）配合和参与珍贵水书文献典籍翻译及其文化研究；（五）法律法规规定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_73beec086c2f_18 : Rule :=
  ⟨"水书文化代表性项目的代表性传承人应当履行下列义务：", .duty, ["从事水书文化传承、技艺展示、艺术创作等活动", "培养水书文化传承人、推广水族语言文字", "依法收藏、保存或者展示有关水书文化原始资料、实物", "配合和参与珍贵水书文献典籍翻译及其文化研究", "法律法规规定的其他义务"]⟩
theorem rule_73beec086c2f_18 (e : Evidence) :
    confirmed check_73beec086c2f_18 e = true ↔ e.sameCase = true ∧ e.common check_73beec086c2f_18.head = .yes ∧
      (∃ s ∈ check_73beec086c2f_18.items, matched check_73beec086c2f_18 e s = true) ∧
      (requiresAll check_73beec086c2f_18.mode = true → ∀ s ∈ check_73beec086c2f_18.items, accounted check_73beec086c2f_18 e s = true) :=
  confirmed_iff check_73beec086c2f_18 e
set_option maxRecDepth 4096 in
example : tests check_73beec086c2f_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
