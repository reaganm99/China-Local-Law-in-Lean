import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十九条（节选）　下列机关和人员可以向常务委员会提出属于常务委员会职权范围内的议案：（一）常务委员会主任会议；（二）自治州人民政府；（三）自治州人民代表大会专门委员会；（四）常务委员会组成人员五人以上联名。
列举事项的分项归属
-/
def check_f49b044c4245_19 : Rule :=
  ⟨"下列机关和人员可以向常务委员会提出属于常务委员会职权范围内的议案：", .candidate, ["常务委员会主任会议", "自治州人民政府", "自治州人民代表大会专门委员会", "常务委员会组成人员五人以上联名"]⟩
theorem rule_f49b044c4245_19 (e : Evidence) :
    confirmed check_f49b044c4245_19 e = true ↔ e.sameCase = true ∧ e.common check_f49b044c4245_19.head = .yes ∧
      (∃ s ∈ check_f49b044c4245_19.items, matched check_f49b044c4245_19 e s = true) ∧
      (requiresAll check_f49b044c4245_19.mode = true → ∀ s ∈ check_f49b044c4245_19.items, accounted check_f49b044c4245_19 e s = true) :=
  confirmed_iff check_f49b044c4245_19 e
set_option maxRecDepth 4096 in
example : tests check_f49b044c4245_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十九条（节选）　任何单位和个人不得有下列行为：（一）未经许可擅自使用精河枸杞地理标志专用标志；（二）获准使用精河枸杞地理标志专用标志，但未按照相应标准、管理规范或者相关使用管理规则组织生产；（三）在标注精河枸杞地理标志专用标志或者地理标志证明商标的枸杞中掺杂非本产区枸杞；（四）伪造、变造、冒用或者擅自出租、出借或者转让精河枸杞地理标志专用标志；（五）擅自更改精河枸杞地理标志专用标志名称的表述方式或者专用标志的图案形状、构成、文字字体、图文比例、色值等；（六）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_f9c3cbbd5bd4_39 : Rule :=
  ⟨"任何单位和个人不得有下列行为：", .prohibited, ["未经许可擅自使用精河枸杞地理标志专用标志", "获准使用精河枸杞地理标志专用标志，但未按照相应标准、管理规范或者相关使用管理规则组织生产", "在标注精河枸杞地理标志专用标志或者地理标志证明商标的枸杞中掺杂非本产区枸杞", "伪造、变造、冒用或者擅自出租、出借或者转让精河枸杞地理标志专用标志", "擅自更改精河枸杞地理标志专用标志名称的表述方式或者专用标志的图案形状、构成、文字字体、图文比例、色值等", "法律、法规禁止的其他行为"]⟩
theorem rule_f9c3cbbd5bd4_39 (e : Evidence) :
    confirmed check_f9c3cbbd5bd4_39 e = true ↔ e.sameCase = true ∧ e.common check_f9c3cbbd5bd4_39.head = .yes ∧
      (∃ s ∈ check_f9c3cbbd5bd4_39.items, matched check_f9c3cbbd5bd4_39 e s = true) ∧
      (requiresAll check_f9c3cbbd5bd4_39.mode = true → ∀ s ∈ check_f9c3cbbd5bd4_39.items, accounted check_f9c3cbbd5bd4_39 e s = true) :=
  confirmed_iff check_f9c3cbbd5bd4_39 e
set_option maxRecDepth 4096 in
example : tests check_f9c3cbbd5bd4_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第七条（节选）　赛里木湖风景名胜区管理委员会（以下简称赛里木湖管理机构）是州人民政府的派出机构，负责对赛里木湖的自然资源、自然环境保护和利用实施统一管理，具体履行下列职责：（一）组织实施赛里木湖景区总体规划、控制性规划、修建性详细规划和各类专项规划及相关的管理制度；（二）建设、维护、管理赛里木湖基础设施，改善游览条件，提供优质生态产品和服务；（三）规范、管理和监督赛里木湖内的旅游活动、商业特许经营和一般经营活动；（四）根据赛里木湖生态环境承载力合理确定游客规模；（五）组织开展赛里木湖历史文化、地域文化的传承整理、挖掘工作，做好保护赛里木湖自然资源、人文景观的宣传；（六）宣传、执行有关法律、法规和本条例；（七）完成州人民政府赋予的其他职责。
职责清单中适用项目的记录
-/
def check_3f5eb158991d_7 : Rule :=
  ⟨"赛里木湖风景名胜区管理委员会（以下简称赛里木湖管理机构）是州人民政府的派出机构，负责对赛里木湖的自然资源、自然环境保护和利用实施统一管理，具体履行下列职责：", .role, ["组织实施赛里木湖景区总体规划、控制性规划、修建性详细规划和各类专项规划及相关的管理制度", "建设、维护、管理赛里木湖基础设施，改善游览条件，提供优质生态产品和服务", "规范、管理和监督赛里木湖内的旅游活动、商业特许经营和一般经营活动", "根据赛里木湖生态环境承载力合理确定游客规模", "组织开展赛里木湖历史文化、地域文化的传承整理、挖掘工作，做好保护赛里木湖自然资源、人文景观的宣传", "宣传、执行有关法律、法规和本条例", "完成州人民政府赋予的其他职责"]⟩
theorem rule_3f5eb158991d_7 (e : Evidence) :
    confirmed check_3f5eb158991d_7 e = true ↔ e.sameCase = true ∧ e.common check_3f5eb158991d_7.head = .yes ∧
      (∃ s ∈ check_3f5eb158991d_7.items, matched check_3f5eb158991d_7 e s = true) ∧
      (requiresAll check_3f5eb158991d_7.mode = true → ∀ s ∈ check_3f5eb158991d_7.items, accounted check_3f5eb158991d_7 e s = true) :=
  confirmed_iff check_3f5eb158991d_7 e
set_option maxRecDepth 4096 in
example : tests check_3f5eb158991d_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十二条（节选）　古城遗址的保护对象包括：（一）古城遗址的历史风貌和自然环境；（二）古城遗址内城、外城、城壕、城外居址、窑址、墓葬等遗迹；（三）与古城遗址相关的地上、地下遗存文物，考古发掘出土文物；（四）其他应当依法保护的对象。
列举事项的分项归属
-/
def check_3c7bcf4807aa_12 : Rule :=
  ⟨"古城遗址的保护对象包括：", .candidate, ["古城遗址的历史风貌和自然环境", "古城遗址内城、外城、城壕、城外居址、窑址、墓葬等遗迹", "与古城遗址相关的地上、地下遗存文物，考古发掘出土文物", "其他应当依法保护的对象"]⟩
theorem rule_3c7bcf4807aa_12 (e : Evidence) :
    confirmed check_3c7bcf4807aa_12 e = true ↔ e.sameCase = true ∧ e.common check_3c7bcf4807aa_12.head = .yes ∧
      (∃ s ∈ check_3c7bcf4807aa_12.items, matched check_3c7bcf4807aa_12 e s = true) ∧
      (requiresAll check_3c7bcf4807aa_12.mode = true → ∀ s ∈ check_3c7bcf4807aa_12.items, accounted check_3c7bcf4807aa_12 e s = true) :=
  confirmed_iff check_3c7bcf4807aa_12 e
set_option maxRecDepth 4096 in
example : tests check_3c7bcf4807aa_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十八条（节选）　在古城遗址建设控制地带内，禁止下列活动：（一）进行破坏古城遗址历史风貌的建设工程；（二）建设污染古城遗址及其环境的设施；（三）进行取土等可能影响古城遗址安全及其环境的活动；（四）修建歪曲历史、消解中华文化内涵、淡化民族团结进步的人造景观、景点；（五）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_3c7bcf4807aa_18 : Rule :=
  ⟨"在古城遗址建设控制地带内，禁止下列活动：", .prohibited, ["进行破坏古城遗址历史风貌的建设工程", "建设污染古城遗址及其环境的设施", "进行取土等可能影响古城遗址安全及其环境的活动", "修建歪曲历史、消解中华文化内涵、淡化民族团结进步的人造景观、景点", "法律、法规禁止的其他行为"]⟩
theorem rule_3c7bcf4807aa_18 (e : Evidence) :
    confirmed check_3c7bcf4807aa_18 e = true ↔ e.sameCase = true ∧ e.common check_3c7bcf4807aa_18.head = .yes ∧
      (∃ s ∈ check_3c7bcf4807aa_18.items, matched check_3c7bcf4807aa_18 e s = true) ∧
      (requiresAll check_3c7bcf4807aa_18.mode = true → ∀ s ∈ check_3c7bcf4807aa_18.items, accounted check_3c7bcf4807aa_18 e s = true) :=
  confirmed_iff check_3c7bcf4807aa_18 e
set_option maxRecDepth 4096 in
example : tests check_3c7bcf4807aa_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第四条（节选）　综保区管理委员会（以下简称管委会）是自治州人民政府派出机构，负责统筹综保区的日常管理和服务工作，按照授权或者委托主要履行以下职责：（一）组织编制综保区专项规划和发展规划，按法定程序报请批准后组织实施；（二）统筹协调综保区的改革发展和体制机制创新，制定、实施各项管理制度；（三）负责综保区建设、企业服务、人才引进、科技创新等公共服务工作；（四）组织编制产业发展目录，组织、推进招商引资、产业布局、开发建设活动，协调推进综保区重点、重大投资项目建设；（五）负责综保区内进出口贸易企业服务和管理、举办和组织企业参加国内外经贸展览会、论坛、洽谈会，促进对外贸易、双向投资和经济技术合作以及对外交往交流活动。
职责清单中适用项目的记录
-/
def check_f42c88df1007_4 : Rule :=
  ⟨"综保区管理委员会（以下简称管委会）是自治州人民政府派出机构，负责统筹综保区的日常管理和服务工作，按照授权或者委托主要履行以下职责：", .role, ["组织编制综保区专项规划和发展规划，按法定程序报请批准后组织实施", "统筹协调综保区的改革发展和体制机制创新，制定、实施各项管理制度", "负责综保区建设、企业服务、人才引进、科技创新等公共服务工作", "组织编制产业发展目录，组织、推进招商引资、产业布局、开发建设活动，协调推进综保区重点、重大投资项目建设", "负责综保区内进出口贸易企业服务和管理、举办和组织企业参加国内外经贸展览会、论坛、洽谈会，促进对外贸易、双向投资和经济技术合作以及对外交往交流活动"]⟩
theorem rule_f42c88df1007_4 (e : Evidence) :
    confirmed check_f42c88df1007_4 e = true ↔ e.sameCase = true ∧ e.common check_f42c88df1007_4.head = .yes ∧
      (∃ s ∈ check_f42c88df1007_4.items, matched check_f42c88df1007_4 e s = true) ∧
      (requiresAll check_f42c88df1007_4.mode = true → ∀ s ∈ check_f42c88df1007_4.items, accounted check_f42c88df1007_4 e s = true) :=
  confirmed_iff check_f42c88df1007_4 e
set_option maxRecDepth 4096 in
example : tests check_f42c88df1007_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
