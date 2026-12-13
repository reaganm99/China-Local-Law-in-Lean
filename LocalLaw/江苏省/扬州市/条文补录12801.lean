import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十二条（节选）　明清历史城区保护内容：（一）城市历史风貌形态和空间结构，包括传统路网、街巷体系和历史水系，传统建筑外形、空间布局和色彩，传统地形地貌和绿化空间；（二）历史文化街区、文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑和传统风貌建筑；（三）历代城池遗址；（四）工业遗产；（五）古典园林、古树名木、古井、古桥梁、古牌坊、古碑刻；（六）淮海路、国庆路、渡江路、甘泉路、广陵路的行道树；（七）历史地名（古街巷名）、历史建（构）筑物名称、商业老字号；（八）重大历史事件、重要历史人物有关的遗址、遗迹；（九）非物质文化遗产；（十）其他具有保护价值的遗址、遗迹。
列举事项的分项归属
-/
def check_234192e19514_22 : Rule :=
  ⟨"明清历史城区保护内容：", .candidate, ["城市历史风貌形态和空间结构，包括传统路网、街巷体系和历史水系，传统建筑外形、空间布局和色彩，传统地形地貌和绿化空间", "历史文化街区、文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑和传统风貌建筑", "历代城池遗址", "工业遗产", "古典园林、古树名木、古井、古桥梁、古牌坊、古碑刻", "淮海路、国庆路、渡江路、甘泉路、广陵路的行道树", "历史地名（古街巷名）、历史建（构）筑物名称、商业老字号", "重大历史事件、重要历史人物有关的遗址、遗迹", "非物质文化遗产", "其他具有保护价值的遗址、遗迹"]⟩
theorem rule_234192e19514_22 (e : Evidence) :
    confirmed check_234192e19514_22 e = true ↔ e.sameCase = true ∧ e.common check_234192e19514_22.head = .yes ∧
      (∃ s ∈ check_234192e19514_22.items, matched check_234192e19514_22 e s = true) ∧
      (requiresAll check_234192e19514_22.mode = true → ∀ s ∈ check_234192e19514_22.items, accounted check_234192e19514_22 e s = true) :=
  confirmed_iff check_234192e19514_22 e
set_option maxRecDepth 4096 in
example : tests check_234192e19514_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十三条（节选）　古城遗址区保护内容：（一）战国—六朝广陵城、隋江都宫城、唐子城、南宋宝祐城等城池遗址；（二）唐罗城、五代周小城、宋大城和宋夹城等城池遗址、遗迹；（三）古邗沟、古运河、漕河、护城河等历史河道（床）及其桥梁、码头、涵闸、堤坝等设施遗迹；（四）文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑；（五）历史形成的具有保护价值的冈阜、池塘、园林遗址；（六）探明的古代道路、衙署、寺庙、宫观、驿站、市场、手工业作坊、重要建筑基址、古墓葬等遗存；（七）历史地名、历史建（构）筑物名称、商业老字号；（八）其他具有保护价值的遗址、遗迹。
列举事项的分项归属
-/
def check_234192e19514_23 : Rule :=
  ⟨"古城遗址区保护内容：", .candidate, ["战国—六朝广陵城、隋江都宫城、唐子城、南宋宝祐城等城池遗址", "唐罗城、五代周小城、宋大城和宋夹城等城池遗址、遗迹", "古邗沟、古运河、漕河、护城河等历史河道（床）及其桥梁、码头、涵闸、堤坝等设施遗迹", "文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑", "历史形成的具有保护价值的冈阜、池塘、园林遗址", "探明的古代道路、衙署、寺庙、宫观、驿站、市场、手工业作坊、重要建筑基址、古墓葬等遗存", "历史地名、历史建（构）筑物名称、商业老字号", "其他具有保护价值的遗址、遗迹"]⟩
theorem rule_234192e19514_23 (e : Evidence) :
    confirmed check_234192e19514_23 e = true ↔ e.sameCase = true ∧ e.common check_234192e19514_23.head = .yes ∧
      (∃ s ∈ check_234192e19514_23.items, matched check_234192e19514_23 e s = true) ∧
      (requiresAll check_234192e19514_23.mode = true → ∀ s ∈ check_234192e19514_23.items, accounted check_234192e19514_23 e s = true) :=
  confirmed_iff check_234192e19514_23 e
set_option maxRecDepth 4096 in
example : tests check_234192e19514_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第八条（节选）　下列事项由业主共同决定：（一）制定和修改业主大会议事规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会成员；（四）选聘和解聘物业服务企业等管理人；（五）使用建筑物及其附属设施的维修资金；（六）筹集建筑物及其附属设施的维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分的用途，或者利用共有部分从事经营活动及其所得收益的分配与使用；（九）确定业主大会、业主委员会工作经费及标准，确定业主委员会成员工作补贴及标准；（十）有关业主共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_e2d6534afc19_8 : Rule :=
  ⟨"下列事项由业主共同决定：", .candidate, ["制定和修改业主大会议事规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会成员", "选聘和解聘物业服务企业等管理人", "使用建筑物及其附属设施的维修资金", "筹集建筑物及其附属设施的维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途，或者利用共有部分从事经营活动及其所得收益的分配与使用", "确定业主大会、业主委员会工作经费及标准，确定业主委员会成员工作补贴及标准", "有关业主共有和共同管理权利的其他重大事项"]⟩
theorem rule_e2d6534afc19_8 (e : Evidence) :
    confirmed check_e2d6534afc19_8 e = true ↔ e.sameCase = true ∧ e.common check_e2d6534afc19_8.head = .yes ∧
      (∃ s ∈ check_e2d6534afc19_8.items, matched check_e2d6534afc19_8 e s = true) ∧
      (requiresAll check_e2d6534afc19_8.mode = true → ∀ s ∈ check_e2d6534afc19_8.items, accounted check_e2d6534afc19_8 e s = true) :=
  confirmed_iff check_e2d6534afc19_8 e
set_option maxRecDepth 4096 in
example : tests check_e2d6534afc19_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
