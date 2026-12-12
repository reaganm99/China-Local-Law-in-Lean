import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第十七条　单位或者个人违反本条例第七条第一项规定，遇冰雪天气不及时清除责任区域内冰雪的，由城市管理部门视情节轻重，对个人处以50元以上500元以下罚款，对单位处以500元以上5000元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_fc4cb7b49f83_17 := inBand 5000 50000
theorem rule_fc4cb7b49f83_17 (fen : Nat) :
    check_fc4cb7b49f83_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_fc4cb7b49f83_17 4999, check_fc4cb7b49f83_17 5000, check_fc4cb7b49f83_17 50000, check_fc4cb7b49f83_17 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第十八条　单位或者个人违反本条例第七条第二项规定，损坏责任区域内花草树木、破坏责任区域内绿化设施、占用责任区域内绿地的，由市人民政府林业绿化部门或者其授权的单位，责令停止侵害，视情节轻重，对个人处以50元以上200元以下罚款，对单位处以500元以上2000元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「50元以上200元以下罚款」
-/
def check_fc4cb7b49f83_18 := inBand 5000 20000
theorem rule_fc4cb7b49f83_18 (fen : Nat) :
    check_fc4cb7b49f83_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_fc4cb7b49f83_18 4999, check_fc4cb7b49f83_18 5000, check_fc4cb7b49f83_18 20000, check_fc4cb7b49f83_18 20001) =
    (false, true, true, false) := by decide

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第十九条　单位或者个人违反本条例第七条第三项规定，造成责任区域噪音污染的，由城市管理部门视情节轻重，对个人处以500元以上2000元以下罚款，对单位处以5000元以上2万元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_fc4cb7b49f83_19 := inBand 50000 200000
theorem rule_fc4cb7b49f83_19 (fen : Nat) :
    check_fc4cb7b49f83_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_fc4cb7b49f83_19 49999, check_fc4cb7b49f83_19 50000, check_fc4cb7b49f83_19 200000, check_fc4cb7b49f83_19 200001) =
    (false, true, true, false) := by decide

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第二十条　单位或者个人违反本条例第七条第三项规定，擅自在责任区域设置路障等妨碍通行设施的，责令改正，由城市管理部门视情节轻重，对个人处以50元以上500元以下罚款，对单位处以500元以上5000元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_fc4cb7b49f83_20 := inBand 5000 50000
theorem rule_fc4cb7b49f83_20 (fen : Nat) :
    check_fc4cb7b49f83_20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_fc4cb7b49f83_20 4999, check_fc4cb7b49f83_20 5000, check_fc4cb7b49f83_20 50000, check_fc4cb7b49f83_20 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文
第二十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_fc4cb7b49f83_26 := reached 20200101
theorem rule_fc4cb7b49f83_26 (d : Nat) (h : check_fc4cb7b49f83_26 d) (later : Nat) (le : d ≤ later) :
    check_fc4cb7b49f83_26 later := reached_later h le
example : ¬ check_fc4cb7b49f83_26 20191231 ∧ check_fc4cb7b49f83_26 20200101 := by
  unfold check_fc4cb7b49f83_26 reached
  decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第二十三条　规划用地内规模小于2000平方米的地块不得独立用于经营性开发建设。
未达到规定最小面积的建设用地，有下列情形之一，且不妨碍城乡规划实施的，城乡规划主管部门可以核准建设：
（一）相邻土地为建成道路、河道或者其他无法调整、合并的；
（二）城乡规划街区划分、市政公用设施等限制无法调整、合并的。
任一情形 · 「未达到规定最小面积的建设用地，有下列情形之一，且不妨碍城乡规划实施的，城乡规划主管部门可以核准建设：」
-/
def check_0ad143170747_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_0ad143170747_23 (x1 x2 : Bool) :
    check_0ad143170747_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_0ad143170747_23]
example : (check_0ad143170747_23 false false, check_0ad143170747_23 false true, check_0ad143170747_23 true false) =
    (false, true, true) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第二十四条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持选址申请书、拟选址地段的现状地形图、经相关部门批准的项目建议书和相关批准文件、审查意见等相关资料向城乡规划主管部门申请核发选址意见书。建设项目选址意见书按照建设项目审批权限实行分级规划管理。
因安全、环境保护、卫生、资源分布等原因需要独立选址的的重点建设项目，建设单位应当进行规划选址专题论证，编制论证报告，经城乡规划主管部门会同发展和改革、自然资源、生态环境保护等部门审查同意后，方可按照规定程序核发选址意见书。
城乡规划主管部门收到项目建设申请资料之日起十五个工作日内，按照审批权限核发建设项目选址意见书。
建设项目选址意见书的内容应当包括建设项目的基本情况、建设项目的性质和内容是否符合城乡规划、建设项目的规划要求、建设项目选址意见书附图、附件的名称。
建设项目选址意见书的有效期为一年，逾期未重新申领选址意见书、又未申请延期或申请延期未获批准的，该建设项目选址意见书自行失效。
工作日数余量 · 「十五个工作日内」
-/
def check_0ad143170747_24 := remaining .workday 15
theorem rule_0ad143170747_24 (used : Nat) :
    (∃ r : Int, check_0ad143170747_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0ad143170747_24 .workday 14, check_0ad143170747_24 .workday 15, check_0ad143170747_24 .workday 16, check_0ad143170747_24 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第二十五条　核发以划拨方式提供国有土地使用权的建设用地规划许可证，应当符合下列规定：
（一）建设单位或者个人持书面申请、建设项目选址意见书、土地预审意见、建设项目批准核准备案文件以及现状地形图等图件向城乡规划主管部门提出建设用地规划许可申请；
（二）城乡规划主管部门应当自受理之日起十五个工作日内审查完毕。对符合要求的，提出规划条件，核发建设用地规划许可证；对不符合要求的，应当书面答复并说明理由。
（三）法律、法规对建设项目在交通、水利、林业、环境保护、地质灾害等有明确规定的，建设单位在申请办理建设用地规划许可证时，城乡规划主管部门根据需要，征求其它相关部门对用地位置、界限和相关规划条件的具体意见。
工作日数余量 · 「自受理之日起十五个工作日内」
-/
def check_0ad143170747_25 := remaining .workday 15
theorem rule_0ad143170747_25 (used : Nat) :
    (∃ r : Int, check_0ad143170747_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0ad143170747_25 .workday 14, check_0ad143170747_25 .workday 15, check_0ad143170747_25 .workday 16, check_0ad143170747_25 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第二十六条　核发以出让方式提供国有土地使用权的建设用地规划许可证，应当符合下列规定：
（一）在国有土地使用权出让前，城乡规划主管部门应当依据控制性详细规划提出拟出让地块的规划条件以及附图。规划条件以及附图应当包括出让地块的位置和范围、出让地块的面积、土地使用性质、容积率、绿地率、建筑密度、建筑高度、建筑风貌、建筑退界、必须配置的公共服务设施和市政基础设施的用地面积以及其他要求。未确定规划条件的地块，不得出让国有土地使用权；
（二）规划条件以及附图，应当作为国有土地使用权出让合同的必要组成部分。规划条件及其附图未纳入国有土地使用权出让合同的，该国有土地使用权出让合同无效；
（三）在签订国有土地使用权出让合同后，建设单位或者个人应当持书面申请、建设项目总平面图、现状地形图、国有土地使用权出让合同和建设项目批准、核准、备案文件等资料向城乡规划主管部门申请核发建设用地规划许可证；
（四）城乡规划主管部门应当自受理之日起十五个工作日内审查完毕。对符合规划条件的，应当核发建设用地规划许可证及其附图附件；对不符合规划条件的，应当书面答复并说明理由；
（五）法律、法规对建设项目在交通、水利、林业、环境保护、地质灾害等有明确规定的，建设单位在申请办理建设用地规划许可证时，城乡规划主管部门根据需要，征求其它相关部门对用地位置、界限和相关规划条件的具体意见。
工作日数余量 · 「自受理之日起十五个工作日内」
-/
def check_0ad143170747_26 := remaining .workday 15
theorem rule_0ad143170747_26 (used : Nat) :
    (∃ r : Int, check_0ad143170747_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0ad143170747_26 .workday 14, check_0ad143170747_26 .workday 15, check_0ad143170747_26 .workday 16, check_0ad143170747_26 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第二十八条　在用地范围内，确需分割转让国有土地使用权的，转让方、受让方在办理国有土地使用权转让手续前，应当持国有土地使用权出让合同、转让合同、自然资源主管部门书面意见、原建设用地规划许可证和建设项目批准、核准、备案文件等资料，向城乡规划主管部门提出用地规划许可证变更申请。
对符合详细规划的，城乡规划主管部门应当自受理之日起十五个工作日内，根据原地块规划条件核定分割后的各地块规划条件，办理建设用地规划许可证变更手续；对不符合详细规划的，不予变更并书面说明理由。
原用地未进行整体规划的，分割后用地规模按本条例第二十三条规定办理。
转让方、受让方不得改变规划确定的使用性质和使用方式。
工作日数余量 · 「自受理之日起十五个工作日内」
-/
def check_0ad143170747_28 := remaining .workday 15
theorem rule_0ad143170747_28 (used : Nat) :
    (∃ r : Int, check_0ad143170747_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0ad143170747_28 .workday 14, check_0ad143170747_28 .workday 15, check_0ad143170747_28 .workday 16, check_0ad143170747_28 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第三十二条　建设工程规划许可证应当按照下列规定办理：
（一）城乡规划主管部门应当在收到建设工程规划设计方案的十五个工作日内完成审查，并出具建设工程规划设计方案审查意见书；
（二）建设单位和个人应当依照城乡规划主管部门审定的建设工程规划设计方案，委托有相应资质等级的单位进行初步设计或者施工图设计，施工图审查机构应当依据规划条件进行施工图审查；
（三）申请办理建设工程规划许可证，应当提交书面申请、土地权属证明文件、建设项目批准、核准或者备案文件、现状地形图、建设工程规划设计方案审查意见书以及附图、建设工程施工设计图以及法律、法规规定的其他资料；
（四）城乡规划主管部门自受理书面申请以及相关资料之日起十五个工作日内办理完毕，经审查同意的，核发建设工程规划许可证；未通过审查的，予以书面答复。
工作日数余量 · 「自受理书面申请以及相关资料之日起十五个工作日内」
-/
def check_0ad143170747_32 := remaining .workday 15
theorem rule_0ad143170747_32 (used : Nat) :
    (∃ r : Int, check_0ad143170747_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0ad143170747_32 .workday 14, check_0ad143170747_32 .workday 15, check_0ad143170747_32 .workday 16, check_0ad143170747_32 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第三十四条　取得建设工程规划许可证的建设工程开工前，建设单位或者个人应当委托具有相应资质的勘测单位进行建设工程坐标放线，并向城乡规划主管部门提出验线申请，城乡规划主管部门应当在五个工作日内进行验线，经城乡规划主管部门验线合格后开工建设。
工作日数余量 · 「五个工作日内」
-/
def check_0ad143170747_34 := remaining .workday 5
theorem rule_0ad143170747_34 (used : Nat) :
    (∃ r : Int, check_0ad143170747_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0ad143170747_34 .workday 4, check_0ad143170747_34 .workday 5, check_0ad143170747_34 .workday 6, check_0ad143170747_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第三十五条　建设工程竣工后，建设单位或者个人应当向城乡规划主管部门提交竣工图和竣工测绘报告等资料，申请规划核实。城乡规划主管部门受理申请后应当在十五个工作日内对建设工程是否符合规划条件进行核实。经审核，符合规划条件的，出具建设工程规划核实合格证明；不符合规划条件的，应当书面告知理由并明确整改要求。
未经核实或者核实不符合规划条件的，建设单位不得组织竣工验收，相关部门不得办理权属登记和经营许可手续。
工作日数余量 · 「十五个工作日内」
-/
def check_0ad143170747_35 := remaining .workday 15
theorem rule_0ad143170747_35 (used : Nat) :
    (∃ r : Int, check_0ad143170747_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0ad143170747_35 .workday 14, check_0ad143170747_35 .workday 15, check_0ad143170747_35 .workday 16, check_0ad143170747_35 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第三十七条　在城市（镇）规划区内乡、村庄规划区外，进行临时建设（包括设置临时市场、搭建货亭、摊点、工棚、料棚以及其他临时建筑物、构筑物）的，建设单位应当持有关批准文件向市、县（区）城乡规划主管部门申请办理临时建设用地规划许可证、临时建设工程规划许可证，确需使用未经征用土地的，应向自然资源部门申请办理临时用地手续；在城市（镇）规划区内外的乡、村庄规划区内进行临时建设的，建设单位应当向乡（镇）人民政府提出申请办理临时乡村建设规划许可证。
城乡规划主管部门应当自受理之日起十个工作日内作出是否核发临时建设用地规划许可证、临时建设工程规划许可证或者临时乡村建设规划许可证的决定。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_0ad143170747_37 := remaining .workday 10
theorem rule_0ad143170747_37 (used : Nat) :
    (∃ r : Int, check_0ad143170747_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_0ad143170747_37 .workday 9, check_0ad143170747_37 .workday 10, check_0ad143170747_37 .workday 11, check_0ad143170747_37 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第四十二条　建设单位或者个人应当按照乡村建设规划许可的内容进行建设，不得擅自变更；确需变更的，应当经原许可机关批准。
取得乡村建设规划许可证的建设工程开工前，建设单位或者个人应当向所在地城乡规划主管部门申请验线。城乡规划主管部门应当自受理申请之日起五个工作日内进行验线。未经验线，建设工程不得开工。
乡村建设项目竣工后，建设单位或者个人应当对建设工程是否符合乡村建设规划许可的内容向城乡规划主管部门申请核实。
城乡规划主管部门可以委托乡（镇）人民政府对农村集体土地上的农牧民自建房进行规划验线。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_0ad143170747_42 := remaining .workday 5
theorem rule_0ad143170747_42 (used : Nat) :
    (∃ r : Int, check_0ad143170747_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0ad143170747_42 .workday 4, check_0ad143170747_42 .workday 5, check_0ad143170747_42 .workday 6, check_0ad143170747_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第五十三条　城乡规划主管部门有下列行为之一的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评，对有关负责人和其他直接责任人员依法给予行政处分：
（一）未依法组织编制城市的控制性详细规划、县人民政府所在地镇（乡）的控制性详细规划的；
（二）违反控制性详细规划提供规划条件或者擅自改变规划条件的；
（三）超越职权或者对不符合法定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证、临时用地规划许可证以及临时建设工程规划许可证的；
（四）对符合法定条件的申请人未在法定期限内核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
（五）未按照规划要求进行规划验线和规划核实的；
（六）对违反规划进行建设的行为不依法履行监督检查职责的。
任一情形 · 「城乡规划主管部门有下列行为之一的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评，对有关负责人和其他直接责任人员依法给予行政处分：」
-/
def check_0ad143170747_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0ad143170747_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0ad143170747_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0ad143170747_53, and_assoc]
example : (check_0ad143170747_53 false false false false false false, check_0ad143170747_53 false false false false false true, check_0ad143170747_53 true false false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第五十四条　县级以上人民政府有关部门有下列行为之一的，由同级人民政府、上级人民政府有关部门或者监察机关责令改正，通报批评，对有关负责人和其他直接责任人员依法给予行政处分：
（一）未依法取得选址意见书的建设项目核发建设项目批准或者核准文件的；
（二）未依法在国有土地使用权出让合同中确定规划条件，或者擅自改变国有土地使用权出让合同中依法确定的规划条件的；
（三）未依法取得建设用地规划许可证的建设单位划拨国有土地使用权，或者擅自改变建设用地规划许可证的内容划拨国有土地使用权的；
（四）未取得建设工程规划许可证的建设单位办理建设项目施工许可的。
任一情形 · 「县级以上人民政府有关部门有下列行为之一的，由同级人民政府、上级人民政府有关部门或者监察机关责令改正，通报批评，对有关负责人和其他直接责任人员依法给予行政处分：」
-/
def check_0ad143170747_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0ad143170747_54 (x1 x2 x3 x4 : Bool) :
    check_0ad143170747_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0ad143170747_54, and_assoc]
example : (check_0ad143170747_54 false false false false, check_0ad143170747_54 false false false true, check_0ad143170747_54 true false false false) =
    (false, true, true) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第五十六条　工程设计单位不按照规划条件进行工程设计的，由县级以上人民政府城乡规划主管部门给予警告，没收违法所得。情节严重的，责令其停业整顿，由原发证机关降低资质等级或者吊销资质证书，并处以10万元以上20万元以下的罚款；对单位负责人给予警告，并处以1万元以上3万元以下的罚款；对于注册建筑师和其他专业技术人员可以吊销资格证书，三年内不予注册。
施工图审查机构未依据规划条件进行施工图审查的，由县级以上人民政府城乡规划主管部门给予警告，没收违法所得。情节严重的，责令其停业整顿，由原发证机关降低资质等级或者撤销审查机构的认定，并处以5万元以上10万元以下的罚款；对单位负责人给予警告，并处以1万元以上3万元以下的罚款。
罚款区间 · 「10万元以上20万元以下的罚款」
-/
def check_0ad143170747_56 := inBand 10000000 20000000
theorem rule_0ad143170747_56 (fen : Nat) :
    check_0ad143170747_56 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0ad143170747_56 9999999, check_0ad143170747_56 10000000, check_0ad143170747_56 20000000, check_0ad143170747_56 20000001) =
    (false, true, true, false) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第五十七条　建设单位或者个人未经验线擅自开工的，由县级以上人民政府城乡规划主管部门责令停止建设，限期改正，处以3万元以上5万元以下的罚款。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def check_0ad143170747_57 := inBand 3000000 5000000
theorem rule_0ad143170747_57 (fen : Nat) :
    check_0ad143170747_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0ad143170747_57 2999999, check_0ad143170747_57 3000000, check_0ad143170747_57 5000000, check_0ad143170747_57 5000001) =
    (false, true, true, false) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第五十九条　建设单位或者个人有下列行为之一的，由县级以上人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建（构）筑物超过批准期限不拆除的。
任一情形 · 「建设单位或者个人有下列行为之一的，由县级以上人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款：」
-/
def check_0ad143170747_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0ad143170747_59 (x1 x2 x3 : Bool) :
    check_0ad143170747_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0ad143170747_59, and_assoc]
example : (check_0ad143170747_59 false false false, check_0ad143170747_59 false false true, check_0ad143170747_59 true false false) =
    (false, true, true) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第六十条　建设单位未在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料的，由县级以上人民政府城乡规划主管部门责令限期补报；逾期不补报的，处以1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_0ad143170747_60 := inBand 1000000 5000000
theorem rule_0ad143170747_60 (fen : Nat) :
    check_0ad143170747_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0ad143170747_60 999999, check_0ad143170747_60 1000000, check_0ad143170747_60 5000000, check_0ad143170747_60 5000001) =
    (false, true, true, false) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文
第六十五条　本条例自2018年12月27日起施行。
施行日 · 「本条例自2018年12月27日起施行。」
-/
def check_0ad143170747_65 := reached 20181227
theorem rule_0ad143170747_65 (d : Nat) (h : check_0ad143170747_65 d) (later : Nat) (le : d ≤ later) :
    check_0ad143170747_65 later := reached_later h le
example : ¬ check_0ad143170747_65 20181226 ∧ check_0ad143170747_65 20181227 := by
  unfold check_0ad143170747_65 reached
  decide

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文
第十二条　公众应当文明游园，爱护公共设施设备，自觉维护公共环境卫生，遵守城市公园秩序和社会公德。
城市公园内禁止下列行为：
（一）攀爬树木，损坏树木花草和绿化设施，擅自砍伐树木；
（二）损坏各类设施设备，乱贴乱画、私搭乱建、堆放物料、拉绳挂物；
（三）排放污水、烟尘、有害气体，倾倒废弃物；
（四）随地吐痰、便溺，乱扔塑料袋、果皮纸屑、烟蒂、口香糖等废弃物；
（五）游泳、垂钓、捕捞、洗涤；
（六）营火、烧烤；
（七）法律法规禁止的其他行为。
禁止行为 · 「城市公园内禁止下列行为：」
-/
def check_59fb2faa2dd2_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_59fb2faa2dd2_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_59fb2faa2dd2_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_59fb2faa2dd2_12, and_assoc]
example : (check_59fb2faa2dd2_12 false false false false false false false, check_59fb2faa2dd2_12 false false false false false false true, check_59fb2faa2dd2_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第二十条　禁止下列影响城市容貌和环境卫生的行为：
（一）违反城市规划要求，擅自改变建筑物的高度、体量、色调和风格；
（二）在城市建筑物、设施以及树木上涂写、刻画或者擅自在城市建筑物、设施上张挂、张贴宣传品；
（三）在临街建筑物的阳台和窗外堆放、吊挂有碍市容的物品；
（四）擅自在街道两侧和公共场地堆放物料，搭建非永久性建筑物、构筑物或者其他设施；
（五）在城市道路和公共场所晾晒物品；
（六）随地吐痰、便溺，乱倒污水，乱扔瓶罐、果皮、纸屑、烟蒂、塑料袋等废物；
（七）其他影响城市容貌和环境卫生的行为。
禁止行为 · 「禁止下列影响城市容貌和环境卫生的行为：」
-/
def check_1dd3474418d0_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1dd3474418d0_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1dd3474418d0_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1dd3474418d0_20, and_assoc]
example : (check_1dd3474418d0_20 false false false false false false false, check_1dd3474418d0_20 false false false false false false true, check_1dd3474418d0_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第三十五条　禁止下列破坏城市绿化的行为：
（一）擅自占用城市绿化用地；
（二）损坏城市树木花草和绿化设施；
（三）擅自砍伐城市树木；
（四）在绿地、风景林地内倾倒垃圾、化学物品以及液化气残渣；
（五）其他破坏城市绿化的行为。
禁止行为 · 「禁止下列破坏城市绿化的行为：」
-/
def check_1dd3474418d0_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1dd3474418d0_35 (x1 x2 x3 x4 x5 : Bool) :
    check_1dd3474418d0_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1dd3474418d0_35, and_assoc]
example : (check_1dd3474418d0_35 false false false false false, check_1dd3474418d0_35 false false false false true, check_1dd3474418d0_35 true false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第四十六条　城市管理执法人员在执法过程中应当穿着统一的制式服装，佩戴统一的标志标识，出示执法证件，依照法定程序执法，不得有下列行为：
（一）收缴罚没款物不出具专用票据；
（二）故意损坏、侵占或者擅自处理当事人财物；
（三）辱骂、殴打当事人；
（四）截留、挪用、私分罚没款物；
（五）其他违法行为。
禁止行为 · 「城市管理执法人员在执法过程中应当穿着统一的制式服装，佩戴统一的标志标识，出示执法证件，依照法定程序执法，不得有下列行为：」
-/
def check_1dd3474418d0_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1dd3474418d0_46 (x1 x2 x3 x4 x5 : Bool) :
    check_1dd3474418d0_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1dd3474418d0_46, and_assoc]
example : (check_1dd3474418d0_46 false false false false false, check_1dd3474418d0_46 false false false false true, check_1dd3474418d0_46 true false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十二条　违反本条例规定，投入使用的停车场擅自停止使用或者改作他用的，由城市管理主管部门给予警告，责令限期改正；逾期不改正的，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1dd3474418d0_52 := inBand 1000000 5000000
theorem rule_1dd3474418d0_52 (fen : Nat) :
    check_1dd3474418d0_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1dd3474418d0_52 999999, check_1dd3474418d0_52 1000000, check_1dd3474418d0_52 5000000, check_1dd3474418d0_52 5000001) =
    (false, true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十四条　违反本条例规定，有下列行为之一的，由城市管理主管部门责令改正，按照下列规定处罚：
（一）在城市建筑物、设施以及树木上涂写、刻画的，或者擅自在城市建筑物、设施上张挂、张贴宣传品的，或者在临街建筑物的阳台和窗外堆放、吊挂有碍市容物品的，可以并处警告、一百元以上五百元以下罚款。
（二）擅自在街道两侧和公共场地堆放物料的，可以处二百元以上一千元以下罚款。
（三）随地吐痰、便溺，乱倒污水，乱扔瓶罐、果皮、纸屑、烟蒂、塑料袋等废物的，可以并处警告、十元以上五十元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1dd3474418d0_54 := inBand 10000 50000
theorem rule_1dd3474418d0_54 (fen : Nat) :
    check_1dd3474418d0_54 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1dd3474418d0_54 9999, check_1dd3474418d0_54 10000, check_1dd3474418d0_54 50000, check_1dd3474418d0_54 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十五条　违反本条例规定，在市区内饲养家畜家禽影响市容和环境卫生的，由城市管理主管部门责令其限期处理或者予以没收，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1dd3474418d0_55 := inBand 10000 50000
theorem rule_1dd3474418d0_55 (fen : Nat) :
    check_1dd3474418d0_55 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1dd3474418d0_55 9999, check_1dd3474418d0_55 10000, check_1dd3474418d0_55 50000, check_1dd3474418d0_55 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十七条　违反本条例规定，擅自设置大型户外广告影响市容的，由城市管理主管部门责令限期改正，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1dd3474418d0_57 := inBand 200000 2000000
theorem rule_1dd3474418d0_57 (fen : Nat) :
    check_1dd3474418d0_57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1dd3474418d0_57 199999, check_1dd3474418d0_57 200000, check_1dd3474418d0_57 2000000, check_1dd3474418d0_57 2000001) =
    (false, true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十八条　违反本条例规定，擅自占用城市道路、人行天桥、地下通道、广场、公园及其他公共场所摆摊设点的，由城市管理主管部门责令改正；拒不改正的，可以并处警告、五十元以上二百元以下罚款。
临街从事经营的商户占道经营的，由城市管理主管部门责令改正；拒不改正的，可以并处警告、二百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1dd3474418d0_58 := inBand 5000 20000
theorem rule_1dd3474418d0_58 (fen : Nat) :
    check_1dd3474418d0_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1dd3474418d0_58 4999, check_1dd3474418d0_58 5000, check_1dd3474418d0_58 20000, check_1dd3474418d0_58 20001) =
    (false, true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第五十九条　违反本条例规定，在临时设摊经营区未按照规定的时间、地点、区域范围经营的，由城市管理主管部门责令改正；拒不改正的，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1dd3474418d0_59 := inBand 5000 20000
theorem rule_1dd3474418d0_59 (fen : Nat) :
    check_1dd3474418d0_59 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1dd3474418d0_59 4999, check_1dd3474418d0_59 5000, check_1dd3474418d0_59 20000, check_1dd3474418d0_59 20001) =
    (false, true, true, false) := by decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文
第六十条　违反本条例规定，擅自占用城市绿化用地的，由城市管理主管部门责令限期退还、恢复原状，可以处三万元以下罚款。
损坏城市树木花草的，由城市管理主管部门责令停止违法行为，对个人可以处五十元以上二百元以下罚款；对单位可以处五百元以上二千元以下罚款。
擅自砍伐城市树木的，由城市管理主管部门责令停止违法行为，可以处砍伐树木价值一倍以上三倍以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1dd3474418d0_60 := inBand 5000 20000
theorem rule_1dd3474418d0_60 (fen : Nat) :
    check_1dd3474418d0_60 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1dd3474418d0_60 4999, check_1dd3474418d0_60 5000, check_1dd3474418d0_60 20000, check_1dd3474418d0_60 20001) =
    (false, true, true, false) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文
第十七条　在安全保护范围内，禁止下列危害供水设施安全的行为：
（一）建造建筑物或者构筑物，堆放土方或者杂物；
（二）开沟挖渠、挖坑、取土、挖砂；
（三）圈占、掩埋公共供水设施；
（四）堆放易燃、易爆、有毒有害物质；
（五）其他危害供水设施安全的行为。
禁止行为 · 「在安全保护范围内，禁止下列危害供水设施安全的行为：」
-/
def check_ce05725505c1_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ce05725505c1_17 (x1 x2 x3 x4 x5 : Bool) :
    check_ce05725505c1_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ce05725505c1_17, and_assoc]
example : (check_ce05725505c1_17 false false false false false, check_ce05725505c1_17 false false false false true, check_ce05725505c1_17 true false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文
第二十三条　城镇供水企业应当依法取得营业执照、取水许可证、卫生许可证，并应当具备下列条件：
（一）稳定的供水水源；
（二）符合设计要求的供水设施；
（三）合格的从业人员；
（四）保证安全稳定供水的规章制度；
（五）与供水规模相适应的应急处置能力；
（六）法律、法规规定的其他条件。
全部条件 · 「城镇供水企业应当依法取得营业执照、取水许可证、卫生许可证，并应当具备下列条件：」
-/
def check_ce05725505c1_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_ce05725505c1_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ce05725505c1_23 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_ce05725505c1_23, and_assoc]
example : (check_ce05725505c1_23 true true true true true true, check_ce05725505c1_23 true true true true true false, check_ce05725505c1_23 false true true true true true) =
    (true, false, false) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文
第三十四条　任何单位和个人不得有下列行为：
（一）盗用或者转供城镇公共供水的；
（二）擅自将自建供水或者二次供水设施与城镇公共供水管网连接的；
（三）擅自在城镇公共供水管道上直接装泵抽水的；
（四）擅自改装、拆卸、毁坏结算计量水表的；
（五）产生或者使用有毒有害物质的单位将其生产用水管网系统与城镇供水管网系统直接连接的；
（六）擅自拆除、改装或者迁移城镇供水设施的；
（七）其他危害城镇供水用水安全的。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_ce05725505c1_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ce05725505c1_34 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ce05725505c1_34 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ce05725505c1_34, and_assoc]
example : (check_ce05725505c1_34 false false false false false false false, check_ce05725505c1_34 false false false false false false true, check_ce05725505c1_34 true false false false false false false) =
    (false, true, true) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文
第十六条　建设单位负责组织实施排水设施竣工验收，应当通知城市管理部门参加。排水设施验收合格应当符合下列条件：
（一）符合相关标准和技术规范；
（二）按照批准的文件和图纸施工；
（三）排水管道达到雨水、污水分流的要求；
（四）排水设施完好、畅通；
（五）法律、法规规定的其他条件。
竣工验收合格的，方可交付使用，并自竣工验收合格之日起十五日内，将竣工验收报告及相关资料报城市管理部门备案。
排水设施未经验收或者验收不合格的，不得交付使用。未经验收的排水设施，由建设单位负责维护管理。对验收不合格的排水设施，建设单位应当组织返修或者重建，并负责返修或者重建期间的维护管理。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_923ae85274b8_16 := remaining .day 15
theorem rule_923ae85274b8_16 (used : Nat) :
    (∃ r : Int, check_923ae85274b8_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_923ae85274b8_16 .day 14, check_923ae85274b8_16 .day 15, check_923ae85274b8_16 .day 16, check_923ae85274b8_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文
第三十四条　有下列行为之一的，由城市管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不改正或者造成严重后果的，按照下列规定处罚：
具有转输功能的自建排水设施，妨碍上游雨水、污水的排放或者擅自缩小断面、改变设计功能和高程的，对单位处以10万元以上30万元以下的罚款，对个人处以2万元以上10万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十九条规定，未自行建设沉砂池、隔油池、化粪池、检查井等污水处理设施的，处以2000元以上2万元以下的罚款；造成公共排水管道堵塞的，依法承担赔偿责任。
违反本条例第十八条、第十九条规定，在公共场所
设置自建污水处理设施的，处以2000元以上2万元以下的罚款；造成公共场地损坏的，依法承担赔偿责任。
（四）维护运营单位未对公共排水与污水处理设施定期进行巡查、维护，保证各项设施完好、畅通，安全运行的；未采取有效措施、组织事故抢修的；因巡查、维护不到位，导致窨井盖丢失、损毁，造成人员伤亡和财产损失的，处以10万元以上50万元以下的罚款；造成损失的，依法承担赔偿责任。
（五）有本条例规定的危及城镇排水与污水处理设施安全的行为的，对单位处以10万元以上30万元以下的罚款，对个人处以2万元以上10万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_923ae85274b8_34 := inBand 10000000 50000000
theorem rule_923ae85274b8_34 (fen : Nat) :
    check_923ae85274b8_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_923ae85274b8_34 9999999, check_923ae85274b8_34 10000000, check_923ae85274b8_34 50000000, check_923ae85274b8_34 50000001) =
    (false, true, true, false) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文
第三十六条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_923ae85274b8_36 := reached 20200501
theorem rule_923ae85274b8_36 (d : Nat) (h : check_923ae85274b8_36 d) (later : Nat) (le : d ≤ later) :
    check_923ae85274b8_36 later := reached_later h le
example : ¬ check_923ae85274b8_36 20200430 ∧ check_923ae85274b8_36 20200501 := by
  unfold check_923ae85274b8_36 reached
  decide

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文
第二十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_70d7f58dc077_29 := reached 20240101
theorem rule_70d7f58dc077_29 (d : Nat) (h : check_70d7f58dc077_29 d) (later : Nat) (le : d ≤ later) :
    check_70d7f58dc077_29 later := reached_later h le
example : ¬ check_70d7f58dc077_29 20231231 ∧ check_70d7f58dc077_29 20240101 := by
  unfold check_70d7f58dc077_29 reached
  decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第三十三条　市、县（区）人民政府水行政主管部门和其他有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）不执行或者擅自修改已经批准的河道采砂规划和采砂年度实施方案的；
（二）不按照规定审批发放采砂许可证或者其他批准文件的；
（三）不依法履行河道采砂管理和监督检查职责，导致乱采乱挖现象严重而造成重大损失或者恶劣影响的；
（四）收受贿赂、获取不正当利益，或者为他人谋取不正当利益提供方便的；
（五）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「市、县（区）人民政府水行政主管部门和其他有关部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_014df20eb905_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_014df20eb905_33 (x1 x2 x3 x4 x5 : Bool) :
    check_014df20eb905_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_014df20eb905_33, and_assoc]
example : (check_014df20eb905_33 false false false false false, check_014df20eb905_33 false false false false true, check_014df20eb905_33 true false false false false) =
    (false, true, true) := by decide

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文
第四十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_014df20eb905_40 := reached 20250101
theorem rule_014df20eb905_40 (d : Nat) (h : check_014df20eb905_40 d) (later : Nat) (le : d ≤ later) :
    check_014df20eb905_40 later := reached_later h le
example : ¬ check_014df20eb905_40 20241231 ∧ check_014df20eb905_40 20250101 := by
  unfold check_014df20eb905_40 reached
  decide

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文
第四十三条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_b6f896f333dd_43 := reached 20250301
theorem rule_b6f896f333dd_43 (d : Nat) (h : check_b6f896f333dd_43 d) (later : Nat) (le : d ≤ later) :
    check_b6f896f333dd_43 later := reached_later h le
example : ¬ check_b6f896f333dd_43 20250228 ∧ check_b6f896f333dd_43 20250301 := by
  unfold check_b6f896f333dd_43 reached
  decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第四十二条　违反本条例第十七条第四款规定，未对犬龄满三个月或者免疫间隔期满的犬只进行免疫的，由农业农村（畜牧兽医）部门责令改正，给予警告；拒不改正的，由农业农村（畜牧兽医）部门代作处理，所需费用由养犬人承担，可以处以200元以上1000元以下的罚款。
罚款区间 · 「200元以上1000元以下的罚款」
-/
def check_9595ac088bfd_42 := inBand 20000 100000
theorem rule_9595ac088bfd_42 (fen : Nat) :
    check_9595ac088bfd_42 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_9595ac088bfd_42 19999, check_9595ac088bfd_42 20000, check_9595ac088bfd_42 100000, check_9595ac088bfd_42 100001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第四十三条　违反本条例第十八条第二款规定,养犬未经登记的,由公安机关责令养犬人在七个工作日内补办手续；逾期未补办的，对个人处以200元以上1000元以下的罚款，对单位处以2000元以上1万元以下的罚款；养犬人仍不补办的，没收犬只。
违反本条例第二十二条第一款规定，养犬人未按规定进行年检的，由公安机关责令限期整改，逾期仍未年检的，暂扣犬只，对个人处以200元以上1000元以下的罚款，对单位处以2000元以上1万元以下的罚款。
违反本条例第二十二条第二款、第三款规定，未办理养犬变更登记手续的，由公安机关责令养犬人在七个工作日内补办手续；逾期未补办的，对个人处以100元以上500元以下的罚款，对单位处以500元以上2000元以下的罚款；养犬人仍不补办的，没收犬只，注销养犬登记。
罚款区间 · 「100元以上500元以下的罚款」
-/
def check_9595ac088bfd_43 := inBand 10000 50000
theorem rule_9595ac088bfd_43 (fen : Nat) :
    check_9595ac088bfd_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9595ac088bfd_43 9999, check_9595ac088bfd_43 10000, check_9595ac088bfd_43 50000, check_9595ac088bfd_43 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第四十四条　违反本条例第二十三条第二项规定，养犬人未采取措施制止犬吠影响他人正常生活的，由公安机关给予警告；仍不改正的，处以200元以上500元以下的罚款；罚款后拒不改正的，没收犬只，注销养犬登记。
违反本条例第二十三条第三项规定，虐待或者遗弃犬只的，由公安机关责令改正；拒不改正或者虐待、遗弃犬只造成严重社会影响的，对个人处以200元以上1000元以下的罚款，对单位处以500元以上3000元以下的罚款，没收收容被虐待、遗弃的犬只，注销养犬登记，行为人五年内不得办理养犬登记。
违反本条例第三十五条第二款第四项规定，专业捕犬队遗弃犬只的，由公安机关责令改正，处以1万元以上5万元以下的罚款。
罚款区间 · 「200元以上500元以下的罚款」
-/
def check_9595ac088bfd_44 := inBand 20000 50000
theorem rule_9595ac088bfd_44 (fen : Nat) :
    check_9595ac088bfd_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9595ac088bfd_44 19999, check_9595ac088bfd_44 20000, check_9595ac088bfd_44 50000, check_9595ac088bfd_44 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第四十五条　违反本条例第二十四条第一项、第三项、第四项、第五项、第六项规定携带犬只外出的，由公安机关责令改正，拒不改正的，对个人处以50元以上500元以下的罚款。
罚款区间 · 「50元以上500元以下的罚款」
-/
def check_9595ac088bfd_45 := inBand 5000 50000
theorem rule_9595ac088bfd_45 (fen : Nat) :
    check_9595ac088bfd_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_9595ac088bfd_45 4999, check_9595ac088bfd_45 5000, check_9595ac088bfd_45 50000, check_9595ac088bfd_45 50001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第四十六条　违反本条例第二十五条第三款规定，未对超过限养数量的犬只进行处理的，由公安机关责令养犬人在七日内妥善处置，可以处以200元以上2000元以下的罚款；逾期不处置的，没收犬只。
罚款区间 · 「200元以上2000元以下的罚款」
-/
def check_9595ac088bfd_46 := inBand 20000 200000
theorem rule_9595ac088bfd_46 (fen : Nat) :
    check_9595ac088bfd_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9595ac088bfd_46 19999, check_9595ac088bfd_46 20000, check_9595ac088bfd_46 200000, check_9595ac088bfd_46 200001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第四十七条　违反本条例第二十六条第一款规定，在禁止区域内饲养大型犬、烈性犬的，由公安机关予以警告，责令养犬人在七日内妥善处置，并处以500元以上2000元以下的罚款；逾期不处置的，没收犬只。
违反本条例第二十六条第二款规定，在禁止场所饲养犬只的，由公安机关责令养犬人在七日内妥善处置，对个人处以200元以上1000元以下的罚款，对单位处以1000元以上3000元以下的罚款；逾期不处置的，没收犬只。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def check_9595ac088bfd_47 := inBand 50000 200000
theorem rule_9595ac088bfd_47 (fen : Nat) :
    check_9595ac088bfd_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9595ac088bfd_47 49999, check_9595ac088bfd_47 50000, check_9595ac088bfd_47 200000, check_9595ac088bfd_47 200001) =
    (false, true, true, false) := by decide

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文
第五十条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_9595ac088bfd_50 := reached 20200501
theorem rule_9595ac088bfd_50 (d : Nat) (h : check_9595ac088bfd_50 d) (later : Nat) (le : d ≤ later) :
    check_9595ac088bfd_50 later := reached_later h le
example : ¬ check_9595ac088bfd_50 20200430 ∧ check_9595ac088bfd_50 20200501 := by
  unfold check_9595ac088bfd_50 reached
  decide

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文
第九条　有下列情形之一的住房，不得出租：
（一）属于违法建筑的；
（二）违反规定改变房屋使用性质的；
（三）不符合安全、防灾等工程建设强制性标准的；
（四）法律、法规禁止出租的其他情形。
任一情形 · 「有下列情形之一的住房，不得出租：」
-/
def check_9213a3460b02_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9213a3460b02_9 (x1 x2 x3 x4 : Bool) :
    check_9213a3460b02_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9213a3460b02_9, and_assoc]
example : (check_9213a3460b02_9 false false false false, check_9213a3460b02_9 false false false true, check_9213a3460b02_9 true false false false) =
    (false, true, true) := by decide

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文
第十五条　禁止下列危害租赁住房消防安全的行为：
（一）占用、堵塞、封闭疏散楼梯、疏散通道、安全出口；
（二）损坏、挪用或者擅自拆除、停用消防设施和器材；
（三）携带电动自行车、电动摩托车及其电池进入电梯轿厢；
（四）在公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车或者为其充电；
（五）危害供电、用电安全，扰乱供电、用电秩序；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列危害租赁住房消防安全的行为：」
-/
def check_9213a3460b02_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9213a3460b02_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9213a3460b02_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9213a3460b02_15, and_assoc]
example : (check_9213a3460b02_15 false false false false false false, check_9213a3460b02_15 false false false false false true, check_9213a3460b02_15 true false false false false false) =
    (false, true, true) := by decide

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文
第二十条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_9213a3460b02_20 := reached 20251101
theorem rule_9213a3460b02_20 (d : Nat) (h : check_9213a3460b02_20 d) (later : Nat) (le : d ≤ later) :
    check_9213a3460b02_20 later := reached_later h le
example : ¬ check_9213a3460b02_20 20251031 ∧ check_9213a3460b02_20 20251101 := by
  unfold check_9213a3460b02_20 reached
  decide

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文
第五十三条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_9b3688ca4533_53 := reached 20230501
theorem rule_9b3688ca4533_53 (d : Nat) (h : check_9b3688ca4533_53 d) (later : Nat) (le : d ≤ later) :
    check_9b3688ca4533_53 later := reached_later h le
example : ¬ check_9b3688ca4533_53 20230430 ∧ check_9b3688ca4533_53 20230501 := by
  unfold check_9b3688ca4533_53 reached
  decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第十二条　市、县（区）人民政府文化主管部门应当建立本级非物质文化遗产代表性项目名录，保护本行政区域内具有历史、文化、科学价值的非物质文化遗产。
申报非物质文化遗产代表性项目名录应当符合下列规定：
（一）申报县级非物质文化遗产代表性项目名录的，由乡（镇）、街道办事处对本行政区域内的申报项目进行汇总、筛选后，向县(区)文化主管部门提出申报;
（二）申报市级非物质文化遗产代表性项目名录的，由县(区)人民政府文化主管部门对本行政区域内已经公布的非物质文化遗产代表性项目进行汇总、筛选，经本级人民政府核定后，向市文化主管部门提出申报;
（三）组织专家评审小组和专家评审委员会，对推荐、申请或者建议列入本级或者上一级非物质文化遗产代表性项目名录的非物质文化遗产项目，进行初评和审议，初评意见应当经过专家评审小组成员过半数通过，专家评审委员会对初评意见进行审议，提出评审意见；
（四）评审工作应当遵循公开、公平、公正的原则。经过专家评审委员会审议通过的拟列入本级非物质文化遗产代表性项目名录的代表性项目予以公示，征求公众意见。公示期不得少于二十日；
（五）拟列入本级非物质文化遗产代表性项目名录的代表性项目公示期间，公民、法人和其他组织可以向市、县（区）文化主管部门提出书面异议。市、县（区）人民政府文化主管部门经过调查，认为异议不成立的，应当在三十日内书面告知提出异议人并说明理由；异议成立的，应当重新组织专家按照规定程序进行评审；
（六）拟列入本级非物质文化遗产代表性项目名录的代表性项目公示期满后，县级以上人民政府文化主管部门应当根据专家评审委员会的评审意见和公示结果，拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门备案。
日数余量 · 「三十日内」
-/
def check_42c965811658_12 := remaining .day 30
theorem rule_42c965811658_12 (used : Nat) :
    (∃ r : Int, check_42c965811658_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_42c965811658_12 .day 29, check_42c965811658_12 .day 30, check_42c965811658_12 .day 31, check_42c965811658_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第二十四条　市、县（区）人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人，确定项目保护单位。
非物质文化遗产代表性项目保护单位应当符合下列条件：
（一）有该项目代表性传承人或者相对完整的资料；
（二）有实施该项目保护计划的能力；
（三）有开展传承、展示活动的场所和条件。
全部条件 · 「非物质文化遗产代表性项目保护单位应当符合下列条件：」
-/
def check_42c965811658_24 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_42c965811658_24 (x1 x2 x3 : Bool) :
    check_42c965811658_24 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_42c965811658_24, and_assoc]
example : (check_42c965811658_24 true true true, check_42c965811658_24 true true false, check_42c965811658_24 false true true) =
    (true, false, false) := by decide

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文
第三十八条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_42c965811658_38 := reached 20210101
theorem rule_42c965811658_38 (d : Nat) (h : check_42c965811658_38 d) (later : Nat) (le : d ≤ later) :
    check_42c965811658_38 later := reached_later h le
example : ¬ check_42c965811658_38 20201231 ∧ check_42c965811658_38 20210101 := by
  unfold check_42c965811658_38 reached
  decide

end LocalLaw.Supplement
