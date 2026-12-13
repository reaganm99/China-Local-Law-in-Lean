import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府人力资源社会保障行政部门应当通过政府网站等，将人力资源服务许可和备案的依据、程序、期限、条件、需要提交的材料目录，以及取得行政许可或者经过备案的经营性人力资源服务机构名单及其变更、延续等情况，及时向社会公布。
机构身份与应办事项记录
-/
def check_9979e6132a52_29 : Rule :=
  ⟨"设区的市、县（市、区）人民政府人力资源社会保障行政部门", "通过政府网站等，将人力资源服务许可和备案的依据、程序、期限、条件、需要提交的材料目录，以及取得行政许可或者经过备案的经营性人力资源服务机构名单及其变更、延续等情况，及时向社会公布", .duty⟩
theorem rule_9979e6132a52_29 (e : Evidence) :
    review check_9979e6132a52_29 e = finding check_9979e6132a52_29.role true ↔ e.sameCase = true ∧
    e.identity check_9979e6132a52_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9979e6132a52_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9979e6132a52_29.office check_9979e6132a52_29.remit = .yes :=
  seen_iff check_9979e6132a52_29 e
example : tests check_9979e6132a52_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第四十六条（节选）　省人民政府和有关部门应当深化国际贸易“单一窗口”建设，拓展“单一窗口”服务功能，建立跨境贸易大数据平台，推动监管部门、相关出证机构、港口、船舶公司、进出口企业、物流企业、中间代理商等各类主体信息系统对接和数据实时共享，为市场主体提供通关与物流各环节的货物状态查询服务。
机构身份与应办事项记录
-/
def check_7582db11e014_46 : Rule :=
  ⟨"省人民政府和有关部门", "深化国际贸易“单一窗口”建设，拓展“单一窗口”服务功能，建立跨境贸易大数据平台，推动监管部门、相关出证机构、港口、船舶公司、进出口企业、物流企业、中间代理商等各类主体信息系统对接和数据实时共享，为市场主体提供通关与物流各环节的货物状态查询服务", .duty⟩
theorem rule_7582db11e014_46 (e : Evidence) :
    review check_7582db11e014_46 e = finding check_7582db11e014_46.role true ↔ e.sameCase = true ∧
    e.identity check_7582db11e014_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7582db11e014_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7582db11e014_46.office check_7582db11e014_46.remit = .yes :=
  seen_iff check_7582db11e014_46 e
example : tests check_7582db11e014_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第五条（节选）　长三角政务服务“一网通办”事项有关责任部门应当及时向社会公布线上、线下服务渠道以及办事指南，方便企业和个人查询。
机构身份与应办事项记录
-/
def check_d681ea955b8e_5 : Rule :=
  ⟨"长三角政务服务“一网通办”事项有关责任部门", "及时向社会公布线上、线下服务渠道以及办事指南，方便企业和个人查询", .duty⟩
theorem rule_d681ea955b8e_5 (e : Evidence) :
    review check_d681ea955b8e_5 e = finding check_d681ea955b8e_5.role true ↔ e.sameCase = true ∧
    e.identity check_d681ea955b8e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d681ea955b8e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d681ea955b8e_5.office check_d681ea955b8e_5.remit = .yes :=
  seen_iff check_d681ea955b8e_5 e
example : tests check_d681ea955b8e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第三条（节选）　农民专业合作社应当以农民为成员主体，以服务成员为宗旨，谋求全体成员的共同利益，入社自愿、退社自由，成员地位平等，实行民主管理，盈余主要按照成员与农民专业合作社的交易量（额）比例返还，按照章程规定开展活动。
机构身份与应办事项记录
-/
def check_df2309c455d7_3 : Rule :=
  ⟨"农民专业合作社", "以农民为成员主体，以服务成员为宗旨，谋求全体成员的共同利益，入社自愿、退社自由，成员地位平等，实行民主管理，盈余主要按照成员与农民专业合作社的交易量（额）比例返还，按照章程规定开展活动", .duty⟩
theorem rule_df2309c455d7_3 (e : Evidence) :
    review check_df2309c455d7_3 e = finding check_df2309c455d7_3.role true ↔ e.sameCase = true ∧
    e.identity check_df2309c455d7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df2309c455d7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df2309c455d7_3.office check_df2309c455d7_3.remit = .yes :=
  seen_iff check_df2309c455d7_3 e
example : tests check_df2309c455d7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十三条（节选）　县级以上人民政府以及有关部门应当健全以政府性融资担保机构为主导的担保体系，推动政府性融资担保机构面向民营经济组织扩大业务覆盖范围，支持政府性融资担保机构合理厘定担保费率和期限，逐步减少或者取消小型微型民营经济组织等经营主体资产抵押质押等反担保要求，提高代偿补偿力度，完善尽职免责机制，为民营经济组织提供融资担保服务。
机构身份与应办事项记录
-/
def check_3156a40e9e32_23 : Rule :=
  ⟨"县级以上人民政府以及有关部门", "健全以政府性融资担保机构为主导的担保体系，推动政府性融资担保机构面向民营经济组织扩大业务覆盖范围，支持政府性融资担保机构合理厘定担保费率和期限，逐步减少或者取消小型微型民营经济组织等经营主体资产抵押质押等反担保要求，提高代偿补偿力度，完善尽职免责机制，为民营经济组织提供融资担保服务", .duty⟩
theorem rule_3156a40e9e32_23 (e : Evidence) :
    review check_3156a40e9e32_23 e = finding check_3156a40e9e32_23.role true ↔ e.sameCase = true ∧
    e.identity check_3156a40e9e32_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3156a40e9e32_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3156a40e9e32_23.office check_3156a40e9e32_23.remit = .yes :=
  seen_iff check_3156a40e9e32_23 e
example : tests check_3156a40e9e32_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第四条（节选）　县级以上地方总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_eb2a0b9854ef_4 : Rule :=
  ⟨"县级以上地方总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_eb2a0b9854ef_4 (e : Evidence) :
    review check_eb2a0b9854ef_4 e = finding check_eb2a0b9854ef_4.role true ↔ e.sameCase = true ∧
    e.identity check_eb2a0b9854ef_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb2a0b9854ef_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb2a0b9854ef_4.office check_eb2a0b9854ef_4.remit = .yes :=
  seen_iff check_eb2a0b9854ef_4 e
example : tests check_eb2a0b9854ef_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十四条（节选）　县级以上人民政府征兵办公室应当在审定新兵前，按照有关规定集中组织体格检查、政治考核合格的人员进行役前教育。
机构身份与应办事项记录
-/
def check_57076d6f3e8a_24 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "在审定新兵前，按照有关规定集中组织体格检查、政治考核合格的人员进行役前教育", .duty⟩
theorem rule_57076d6f3e8a_24 (e : Evidence) :
    review check_57076d6f3e8a_24 e = finding check_57076d6f3e8a_24.role true ↔ e.sameCase = true ∧
    e.identity check_57076d6f3e8a_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57076d6f3e8a_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57076d6f3e8a_24.office check_57076d6f3e8a_24.remit = .yes :=
  seen_iff check_57076d6f3e8a_24 e
example : tests check_57076d6f3e8a_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三条（节选）　各级计量行政部门是同级人民政府负责计量监督管理工作的主管部门，对本行政区域内的计量活动实施监督管理。
机构身份与职责记录
-/
def check_e8ba5ef856ed_3 : Rule :=
  ⟨"各级计量行政部门是同级人民政府", "计量监督管理工作的主管部门，对本行政区域内的计量活动实施监督管理", .responsible⟩
theorem rule_e8ba5ef856ed_3 (e : Evidence) :
    review check_e8ba5ef856ed_3 e = finding check_e8ba5ef856ed_3.role true ↔ e.sameCase = true ∧
    e.identity check_e8ba5ef856ed_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8ba5ef856ed_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8ba5ef856ed_3.office check_e8ba5ef856ed_3.remit = .yes :=
  seen_iff check_e8ba5ef856ed_3 e
example : tests check_e8ba5ef856ed_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
