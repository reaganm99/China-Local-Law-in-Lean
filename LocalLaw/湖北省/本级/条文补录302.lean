import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第二条　本条例适用于本省行政区域内工会劳动法律监督活动。
本条例所称工会劳动法律监督，是指工会依法对用人单位遵守劳动法律法规、保障职工合法权益情况进行的有组织的群众监督。
地域和事项 · 「本条例适用于本省行政区域内工会劳动法律监督活动。」
-/
def domain_72726385ed4a_2 : Domain := ⟨"湖北省", "", "工会劳动法律监督活动", false⟩
def check_72726385ed4a_2 := route domain_72726385ed4a_2
theorem rule_72726385ed4a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_72726385ed4a_2 p c fact other = .included ↔ territory domain_72726385ed4a_2 p c ∧
    fact domain_72726385ed4a_2.subject = .yes ∧ (domain_72726385ed4a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_72726385ed4a_2 p c fact other
example : check_72726385ed4a_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_72726385ed4a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_72726385ed4a_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第十四条　县级以上地方总工会劳动法律监督委员会履行下列职责：
（一）宣传劳动法律法规；
（二）对本行政区域内用人单位遵守劳动法律法规情况实施监督，指导、支持下级工会的劳动法律监督工作；
（三）培训、考核工会劳动法律监督员；
（四）接收对违反劳动法律法规、侵害职工合法权益行为的投诉、举报；
（五）通过同级工会提请政府有关部门处理违反劳动法律法规、侵害职工合法权益等问题；
（六）配合人力资源和社会保障等有关部门对用人单位遵守劳动法律法规情况的检查；
（七）法律法规规定的其他劳动法律监督职责。
分项义务 · 「县级以上地方总工会劳动法律监督委员会履行下列职责：」
-/
def check_72726385ed4a_14 := review .obligation 7
theorem rule_72726385ed4a_14 (xs : List Item) :
    check_72726385ed4a_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_72726385ed4a_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_72726385ed4a_14 (List.replicate 7 .yes) = .clear := by decide
example : check_72726385ed4a_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_72726385ed4a_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文
第十五条　基层工会劳动法律监督委员会履行下列职责：
（一）宣传劳动法律法规；
（二）对本区域、本行业或者本单位遵守劳动法律法规情况进行日常监督；
（三）接收对用人单位违反劳动法律法规、侵害职工合法权益行为的投诉、举报，开展调查、处理和反馈；
（四）向用人单位提出依法改正意见；
（五）办理上级工会劳动法律监督委员会交办的事项。
未设工会劳动法律监督委员会的，前款职责由工会劳动法律监督员履行。
分项义务 · 「基层工会劳动法律监督委员会履行下列职责：」
-/
def check_72726385ed4a_15 := review .obligation 5
theorem rule_72726385ed4a_15 (xs : List Item) :
    check_72726385ed4a_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_72726385ed4a_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_72726385ed4a_15 (List.replicate 5 .yes) = .clear := by decide
example : check_72726385ed4a_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_72726385ed4a_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文
第二条　本条例适用于本省行政区域内平安建设及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内平安建设及其监督管理活动。」
-/
def domain_1f657c3caf6d_2 : Domain := ⟨"湖北省", "", "平安建设及其监督管理活动", false⟩
def check_1f657c3caf6d_2 := route domain_1f657c3caf6d_2
theorem rule_1f657c3caf6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f657c3caf6d_2 p c fact other = .included ↔ territory domain_1f657c3caf6d_2 p c ∧
    fact domain_1f657c3caf6d_2.subject = .yes ∧ (domain_1f657c3caf6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f657c3caf6d_2 p c fact other
example : check_1f657c3caf6d_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f657c3caf6d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f657c3caf6d_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文
第五条　平安建设主管机关负责统筹协调、组织指导、检查考评本行政区域内的平安建设工作，履行下列职责：
（一）组织宣传和实施平安建设相关法律、法规和政策；
（二）协调指导有关部门、单位开展平安建设，督促落实平安建设责任；
（三）定期分析研判社会平安稳定形势和重大问题，提出对策建议，督促指导防范化解各类矛盾风险；
（四）组织指导社会治安综合治理中心（工作站）规范化建设、网格化服务管理和平安建设智能化信息化工作；
（五）会同有关部门开展平安建设检查督导、考核评价、表彰奖励等工作；
（六）国家和省规定的其他平安建设职责。
分项义务 · 「平安建设主管机关负责统筹协调、组织指导、检查考评本行政区域内的平安建设工作，履行下列职责：」
-/
def check_1f657c3caf6d_5 := review .obligation 6
theorem rule_1f657c3caf6d_5 (xs : List Item) :
    check_1f657c3caf6d_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1f657c3caf6d_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1f657c3caf6d_5 (List.replicate 6 .yes) = .clear := by decide
example : check_1f657c3caf6d_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_1f657c3caf6d_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文
第二条　本条例适用于本省行政区域内广播电视播出机构的设立，广播电视传输覆盖网的建设、使用和保护，节目的制作、播放和传送等活动及其监督管理。
本条例所称广播电视播出机构，包括广播电台、电视台、广播电视台等。
本条例所称广播电视传输覆盖网，包括从事广播电视节目传输业务的无线台站、卫星上行站、卫星收转站、监测台(站)、有线广播电视传输覆盖网等。
地域和事项 · 「本条例适用于本省行政区域内广播电视播出机构的设立，广播电视传输覆盖网的建设、使用和保护，节目的制作、播放和传送等活动及其监督管理。」
-/
def domain_361ff688f952_2 : Domain := ⟨"湖北省", "", "广播电视播出机构的设立，广播电视传输覆盖网的建设、使用和保护，节目的制作、播放和传送等活动及其监督管理", false⟩
def check_361ff688f952_2 := route domain_361ff688f952_2
theorem rule_361ff688f952_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_361ff688f952_2 p c fact other = .included ↔ territory domain_361ff688f952_2 p c ∧
    fact domain_361ff688f952_2.subject = .yes ∧ (domain_361ff688f952_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_361ff688f952_2 p c fact other
example : check_361ff688f952_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_361ff688f952_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_361ff688f952_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文
第二条　在本省行政区域内建设工程参与各方从事勘察、设计、施工、监理及其中介服务等与建筑市场有关的活动，实施建筑市场监督管理，适用本条例。
地域和事项 · 「在本省行政区域内建设工程参与各方从事勘察、设计、施工、监理及其中介服务等与建筑市场有关的活动，实施建筑市场监督管理，适用本条例。」
-/
def domain_6f4ef5f0be3e_2 : Domain := ⟨"湖北省", "", "建设工程参与各方从事勘察、设计、施工、监理及其中介服务等与建筑市场有关的活动，实施建筑市场监督管理", false⟩
def check_6f4ef5f0be3e_2 := route domain_6f4ef5f0be3e_2
theorem rule_6f4ef5f0be3e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f4ef5f0be3e_2 p c fact other = .included ↔ territory domain_6f4ef5f0be3e_2 p c ∧
    fact domain_6f4ef5f0be3e_2.subject = .yes ∧ (domain_6f4ef5f0be3e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f4ef5f0be3e_2 p c fact other
example : check_6f4ef5f0be3e_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6f4ef5f0be3e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f4ef5f0be3e_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文
第二条　本省行政区域内开发区的规划建设、管理服务以及相关活动，适用本条例。
本条例所称开发区，包括经国务院批准设立的经济技术开发区、高新技术产业开发区等国家级开发区和经省人民政府批准设立的经济开发区、高新技术产业园区、工业园区、产业园等省级开发区。
地域和事项 · 「本省行政区域内开发区的规划建设、管理服务以及相关活动，适用本条例。」
-/
def domain_6bc1d3a5fdd7_2 : Domain := ⟨"湖北省", "", "开发区的规划建设、管理服务以及相关活动", false⟩
def check_6bc1d3a5fdd7_2 := route domain_6bc1d3a5fdd7_2
theorem rule_6bc1d3a5fdd7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6bc1d3a5fdd7_2 p c fact other = .included ↔ territory domain_6bc1d3a5fdd7_2 p c ∧
    fact domain_6bc1d3a5fdd7_2.subject = .yes ∧ (domain_6bc1d3a5fdd7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6bc1d3a5fdd7_2 p c fact other
example : check_6bc1d3a5fdd7_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6bc1d3a5fdd7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6bc1d3a5fdd7_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文
第七条　县级以上人民政府有关部门在本级征兵办公室的统一组织下，履行下列职责：
（一）教育部门负责组织学校开展征兵宣传，指导普通高等学校加强征兵工作站建设和兵员预征预储工作，落实国家教育资助、退役复学等大学生入伍优惠政策，做好应征公民学历信息查验等工作；
（二）公安机关负责组织开展应征公民政治考核和因政治原因退回人员的核查等工作；
（三）财政部门负责保障征兵工作所需经费；
（四）人力资源和社会保障部门负责指导高级技工学校、技师学院加强征兵工作站建设和兵员预征预储工作，做好应征公民专业技能查验等工作；
（五）交通运输部门做好新兵运输保障工作；
（六）卫生健康部门负责组织开展应征公民体格检查、抽查和复查，配合兵役机关做好因身体原因退回人员的协调处置等工作；
（七）退役军人事务部门负责优抚安置和义务兵家庭优待工作，做好入伍新兵的中转保障，并会同有关部门做好退役士兵教育培训、就业创业扶持等工作；
（八）其他有关部门在职责范围内协助做好征兵工作。
分项义务 · 「县级以上人民政府有关部门在本级征兵办公室的统一组织下，履行下列职责：」
-/
def check_968c326561c4_7 := review .obligation 8
theorem rule_968c326561c4_7 (xs : List Item) :
    check_968c326561c4_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_968c326561c4_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_968c326561c4_7 (List.replicate 8 .yes) = .clear := by decide
example : check_968c326561c4_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_968c326561c4_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文
第二条　本省行政区域内的志愿服务及其相关工作，适用本条例。
地域和事项 · 「本省行政区域内的志愿服务及其相关工作，适用本条例。」
-/
def domain_2ea001829bc1_2 : Domain := ⟨"湖北省", "", "的志愿服务及其相关工作", false⟩
def check_2ea001829bc1_2 := route domain_2ea001829bc1_2
theorem rule_2ea001829bc1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ea001829bc1_2 p c fact other = .included ↔ territory domain_2ea001829bc1_2 p c ∧
    fact domain_2ea001829bc1_2.subject = .yes ∧ (domain_2ea001829bc1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ea001829bc1_2 p c fact other
example : check_2ea001829bc1_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2ea001829bc1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ea001829bc1_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文
第二条　本条例适用于本省行政区域内数据权益保护、资源管理、流通利用、产业发展、安全和相关保障措施等。
地域和事项 · 「本条例适用于本省行政区域内数据权益保护、资源管理、流通利用、产业发展、安全和相关保障措施等。」
-/
def domain_20f8718c0a5b_2 : Domain := ⟨"湖北省", "", "数据权益保护、资源管理、流通利用、产业发展、安全和相关保障措施等", false⟩
def check_20f8718c0a5b_2 := route domain_20f8718c0a5b_2
theorem rule_20f8718c0a5b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_20f8718c0a5b_2 p c fact other = .included ↔ territory domain_20f8718c0a5b_2 p c ∧
    fact domain_20f8718c0a5b_2.subject = .yes ∧ (domain_20f8718c0a5b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_20f8718c0a5b_2 p c fact other
example : check_20f8718c0a5b_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_20f8718c0a5b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_20f8718c0a5b_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文
第二条　本省行政区域内旅游者的旅游活动以及旅游的资源保护、规划建设、经营服务、监督管理，适用本条例。
地域和事项 · 「本省行政区域内旅游者的旅游活动以及旅游的资源保护、规划建设、经营服务、监督管理，适用本条例。」
-/
def domain_f1ee77ccddae_2 : Domain := ⟨"湖北省", "", "旅游者的旅游活动以及旅游的资源保护、规划建设、经营服务、监督管理", false⟩
def check_f1ee77ccddae_2 := route domain_f1ee77ccddae_2
theorem rule_f1ee77ccddae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1ee77ccddae_2 p c fact other = .included ↔ territory domain_f1ee77ccddae_2 p c ∧
    fact domain_f1ee77ccddae_2.subject = .yes ∧ (domain_f1ee77ccddae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1ee77ccddae_2 p c fact other
example : check_f1ee77ccddae_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f1ee77ccddae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1ee77ccddae_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文
第二十八条　旅游者在旅游活动中应当履行下列义务：（一）遵守公共秩序和社会公德，爱护旅游设施，遵守安全、卫生规定，保护旅游资源和生态环境，文明旅游；（二）尊重当地民族风俗习惯和宗教信仰；（三）对旅游经营者如实告知与旅游活动相关的个人健康信息，履行旅游合同所约定的义务；（四）遇到不可抗力和突发事件时，对有关部门、机构或者旅游经营者采取的安全防范和应急处置措施，予以协助和配合；（五）积极配合有关组织和人员协商解决旅游活动中发生的纠纷，不得干扰他人的旅游活动，不得损害旅游经营者和旅游从业人员的合法权益；（六）出境旅游者不得在境外非法滞留，随团出境的旅游者不得擅自分团、脱团；（七）法律、法规规定的其他义务。
分项义务 · 「旅游者在旅游活动中应当履行下列义务：」
-/
def check_f1ee77ccddae_28 := review .obligation 7
theorem rule_f1ee77ccddae_28 (xs : List Item) :
    check_f1ee77ccddae_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f1ee77ccddae_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f1ee77ccddae_28 (List.replicate 7 .yes) = .clear := by decide
example : check_f1ee77ccddae_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_f1ee77ccddae_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文
第三十二条　旅游经营者从事旅游经营活动，应当遵守下列规定：（一）按照核定的经营范围开展活动，并在经营场所的醒目位置使用符合国家标准的公共信息图形符号，公示营业执照、经营许可证以及旅游咨询、投诉、救助电话等信息；（二）公开服务项目和收费标准，合理收费；（三）提供真实、准确的旅游服务信息，不得发布虚假广告或者进行虚假宣传，欺骗和误导旅游者；（四）对旅游者的个人信息予以保密；（五）按照约定的服务项目和服务质量标准提供安全卫生、质价相符的旅游服务，不得擅自改变服务项目，降低服务质量标准；（六）尊重旅游者自主选择商品和服务的权利，不得强制、纠缠、诱骗或者胁迫旅游者购买旅游商品和接受旅游服务；（七）法律、法规规定的其他行为。
分项义务 · 「旅游经营者从事旅游经营活动，应当遵守下列规定：」
-/
def check_f1ee77ccddae_32 := review .obligation 7
theorem rule_f1ee77ccddae_32 (xs : List Item) :
    check_f1ee77ccddae_32 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f1ee77ccddae_32 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f1ee77ccddae_32 (List.replicate 7 .yes) = .clear := by decide
example : check_f1ee77ccddae_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_f1ee77ccddae_32 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第二条　本办法适用于本省行政区域内村民委员会的选举工作。
地域和事项 · 「本办法适用于本省行政区域内村民委员会的选举工作。」
-/
def domain_1fce0984abe0_2 : Domain := ⟨"湖北省", "", "村民委员会的选举工作", false⟩
def check_1fce0984abe0_2 := route domain_1fce0984abe0_2
theorem rule_1fce0984abe0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1fce0984abe0_2 p c fact other = .included ↔ territory domain_1fce0984abe0_2 p c ∧
    fact domain_1fce0984abe0_2.subject = .yes ∧ (domain_1fce0984abe0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1fce0984abe0_2 p c fact other
example : check_1fce0984abe0_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_1fce0984abe0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1fce0984abe0_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第十条　村民委员会换届选举期间，县（市、区）和乡镇分别成立村民委员会选举工作指导组，履行下列职责：
（一）宣传有关村民委员会选举的法律、法规和政策；
（二）制定选举工作指导方案，并报上一级基层群众自治指导监督部门备案；
（三）指导和监督村民选举委员会依法开展工作，培训选举工作人员；
（四）掌握选举工作情况，及时报告、依法处理相关问题；
（五）受理有关选举工作的举报、来信来访和申诉；
（六）指导、协调、监督村民委员会完成工作移交；
（七）处理选举工作中的其他事项。
分项义务 · 「村民委员会换届选举期间，县（市、区）和乡镇分别成立村民委员会选举工作指导组，履行下列职责：」
-/
def check_1fce0984abe0_10 := review .obligation 7
theorem rule_1fce0984abe0_10 (xs : List Item) :
    check_1fce0984abe0_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1fce0984abe0_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1fce0984abe0_10 (List.replicate 7 .yes) = .clear := by decide
example : check_1fce0984abe0_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_1fce0984abe0_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第十二条　村民选举委员会在村民委员会选举工作指导组的指导下，履行下列职责：
（一）开展宣传动员工作，告知村民选举事项，解答有关选举的询问，指导村民依法行使选举权利；
（二）制定选举工作方案，经村民会议或者村民代表会议讨论通过，报乡镇村民委员会选举工作指导组备案；
（三）提名并公布监票人、唱票人、计票人等选举工作人员；
（四）组织开展选举工作人员培训；
（五）公布选举日期、投票方式和日程安排等；
（六）审查村民选举资格，登记并公布参加选举的村民名单；
（七）确定村民委员会成员候选人名额，组织候选人推选工作，审查候选人资格，依法确定、公布候选人名单，组织候选人与村民见面；
（八）审查委托投票申请，公布委托人和受委托人名单；
（九）主持选举大会，组织选举投票，确认并公布选举结果；
（十）受理村民意见和申诉；
（十一）主持村民委员会的工作移交；
（十二）建立选举工作档案，总结和上报选举工作情况；
（十三）处理选举工作中的其他事项。
分项义务 · 「村民选举委员会在村民委员会选举工作指导组的指导下，履行下列职责：」
-/
def check_1fce0984abe0_12 := review .obligation 13
theorem rule_1fce0984abe0_12 (xs : List Item) :
    check_1fce0984abe0_12 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_1fce0984abe0_12 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_1fce0984abe0_12 (List.replicate 13 .yes) = .clear := by decide
example : check_1fce0984abe0_12 (List.replicate 13 .unknown) = .pending := by decide
example : check_1fce0984abe0_12 (List.replicate 12 .no) = .wrongCount := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第十九条　村民委员会成员候选人应当具备下列条件：
（一）符合本办法规定，已登记参加选举；
（二）拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益；
（三）具有一定的文化水平和组织、协调、管理能力，能够发展农村经济和社会事业，带领村民共同致富。鼓励符合前款规定条件的农村致富能手、外出务工经商返乡人员、退役军人、本乡本土大中专毕业生等积极参选。被开除中国共产党党籍，因犯罪受过刑事处罚，利用宗族或者黑恶势力从事非法活动，组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
分项义务 · 「村民委员会成员候选人应当具备下列条件：」
-/
def check_1fce0984abe0_19 := review .obligation 3
theorem rule_1fce0984abe0_19 (xs : List Item) :
    check_1fce0984abe0_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1fce0984abe0_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1fce0984abe0_19 (List.replicate 3 .yes) = .clear := by decide
example : check_1fce0984abe0_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_1fce0984abe0_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文
第三十七条　村民委员会成员有下列情形之一的，其职务自行终止：
（一）死亡的；
（二）丧失行为能力的；
（三）被判处刑罚的；
（四）连续两次民主评议不称职的；
（五）法律、法规规定的其他情形。村民委员会成员职务自行终止的，村民委员会应当公告，并报乡镇人民政府和县（市、区）基层群众自治指导监督部门备案。
列举情形之一 · 「村民委员会成员有下列情形之一的，其职务自行终止：」
-/
def check_1fce0984abe0_37 := review .alternative 5
theorem rule_1fce0984abe0_37 (xs : List Item) :
    check_1fce0984abe0_37 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_1fce0984abe0_37 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_1fce0984abe0_37 (List.replicate 5 .no) = .clear := by decide
example : check_1fce0984abe0_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_1fce0984abe0_37 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文
第二条　本条例适用于本省行政区域内档案收集、整理、保护、利用、信息化建设及其监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内档案收集、整理、保护、利用、信息化建设及其监督管理等活动。」
-/
def domain_068a878dedaa_2 : Domain := ⟨"湖北省", "", "档案收集、整理、保护、利用、信息化建设及其监督管理等活动", false⟩
def check_068a878dedaa_2 := route domain_068a878dedaa_2
theorem rule_068a878dedaa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_068a878dedaa_2 p c fact other = .included ↔ territory domain_068a878dedaa_2 p c ∧
    fact domain_068a878dedaa_2.subject = .yes ∧ (domain_068a878dedaa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_068a878dedaa_2 p c fact other
example : check_068a878dedaa_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_068a878dedaa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_068a878dedaa_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文
第九条　县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）编制档案事业发展规划和制定档案工作制度规范，并组织实施；
（三）统筹协调和监督、指导档案工作，对有关法律、法规、规章和国家有关方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）组织、指导档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训；
（五）法律、法规规定的其他职责。
开发区、风景名胜区等各类功能区的管理机构应当确定档案机构或者档案工作人员，保障档案工作依法开展。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：」
-/
def check_068a878dedaa_9 := review .obligation 5
theorem rule_068a878dedaa_9 (xs : List Item) :
    check_068a878dedaa_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_068a878dedaa_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_068a878dedaa_9 (List.replicate 5 .yes) = .clear := by decide
example : check_068a878dedaa_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_068a878dedaa_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文
第二条　本条例适用于本省行政区域内森林资源流转及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内森林资源流转及其管理活动。」
-/
def domain_e2a8a2e390c8_2 : Domain := ⟨"湖北省", "", "森林资源流转及其管理活动", false⟩
def check_e2a8a2e390c8_2 := route domain_e2a8a2e390c8_2
theorem rule_e2a8a2e390c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2a8a2e390c8_2 p c fact other = .included ↔ territory domain_e2a8a2e390c8_2 p c ∧
    fact domain_e2a8a2e390c8_2.subject = .yes ∧ (domain_e2a8a2e390c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2a8a2e390c8_2 p c fact other
example : check_e2a8a2e390c8_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e2a8a2e390c8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2a8a2e390c8_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文
第三条　本省行政区域内新建（含改建、扩建）建筑节能、既有建筑节能改造、建筑用能系统运行节能及其相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内新建（含改建、扩建）建筑节能、既有建筑节能改造、建筑用能系统运行节能及其相关管理活动，适用本条例。」
-/
def domain_eb0208c26ead_3 : Domain := ⟨"湖北省", "", "新建（含改建、扩建）建筑节能、既有建筑节能改造、建筑用能系统运行节能及其相关管理活动", false⟩
def check_eb0208c26ead_3 := route domain_eb0208c26ead_3
theorem rule_eb0208c26ead_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb0208c26ead_3 p c fact other = .included ↔ territory domain_eb0208c26ead_3 p c ∧
    fact domain_eb0208c26ead_3.subject = .yes ∧ (domain_eb0208c26ead_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb0208c26ead_3 p c fact other
example : check_eb0208c26ead_3 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb0208c26ead_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb0208c26ead_3 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文
第五条　县级以上建设主管部门负责本行政区域内建筑节能的监督管理工作，履行下列职责：
（一）宣传、执行有关建筑节能的法律、法规；
（二）拟订建筑节能中长期规划并组织实施；
（三）拟订引导、扶持建筑节能事业发展的政策和措施；
（四）组织建筑节能新技术、新工艺、新设备、新产品、新材料的研发和论证推广；
（五）普及建筑节能知识，提供有关建筑节能的信息、技术、培训等服务；
（六）对新建建筑节能、既有建筑节能改造以及建筑用能系统运行等实施监督管理；
（七）法律、法规规定的其他职责。
县级以上人民政府有关部门按照各自职责，负责建筑节能的相关管理工作。
分项义务 · 「县级以上建设主管部门负责本行政区域内建筑节能的监督管理工作，履行下列职责：」
-/
def check_eb0208c26ead_5 := review .obligation 7
theorem rule_eb0208c26ead_5 (xs : List Item) :
    check_eb0208c26ead_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eb0208c26ead_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eb0208c26ead_5 (List.replicate 7 .yes) = .clear := by decide
example : check_eb0208c26ead_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_eb0208c26ead_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文
第二条　本省行政区域内民用机场的净空区域保护和电磁环境保护，适用本条例。
地域和事项 · 「本省行政区域内民用机场的净空区域保护和电磁环境保护，适用本条例。」
-/
def domain_d4fdb04e05a8_2 : Domain := ⟨"湖北省", "", "民用机场的净空区域保护和电磁环境保护", false⟩
def check_d4fdb04e05a8_2 := route domain_d4fdb04e05a8_2
theorem rule_d4fdb04e05a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4fdb04e05a8_2 p c fact other = .included ↔ territory domain_d4fdb04e05a8_2 p c ∧
    fact domain_d4fdb04e05a8_2.subject = .yes ∧ (domain_d4fdb04e05a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4fdb04e05a8_2 p c fact other
example : check_d4fdb04e05a8_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_d4fdb04e05a8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4fdb04e05a8_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文
第二条　在本省行政区域内从事气候资源保护和利用活动，适用本条例。
本条例所称气候资源，是指可以被人类生产和生活利用的太阳辐射、热量、风、云水、大气成分等自然物质和能量。
地域和事项 · 「在本省行政区域内从事气候资源保护和利用活动，适用本条例。」
-/
def domain_abc73e5515db_2 : Domain := ⟨"湖北省", "", "从事气候资源保护和利用活动", false⟩
def check_abc73e5515db_2 := route domain_abc73e5515db_2
theorem rule_abc73e5515db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abc73e5515db_2 p c fact other = .included ↔ territory domain_abc73e5515db_2 p c ∧
    fact domain_abc73e5515db_2.subject = .yes ∧ (domain_abc73e5515db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abc73e5515db_2 p c fact other
example : check_abc73e5515db_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_abc73e5515db_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abc73e5515db_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文
第二十四条　气候可行性论证报告应当包括下列内容：
（一）规划或者建设项目概况和技术要求；
（二）基础资料来源及其代表性、可靠性说明，现场探测所取得的资料及探测仪器、探测方法、探测环境和探测数据有效性的说明；
（三）气候可行性论证所依据的标准、规范和方法；
（四）规划或者建设项目所在地的气候背景分析；
（五）气候适宜性、风险性以及可能对局地气候产生影响的评估；
（六）预防或者减轻气候影响的对策和建议；
（七）论证结论和适用性说明；
（八）其他有关内容。
分项义务 · 「气候可行性论证报告应当包括下列内容：」
-/
def check_abc73e5515db_24 := review .obligation 8
theorem rule_abc73e5515db_24 (xs : List Item) :
    check_abc73e5515db_24 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_abc73e5515db_24 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_abc73e5515db_24 (List.replicate 8 .yes) = .clear := by decide
example : check_abc73e5515db_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_abc73e5515db_24 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文
第二条　本省行政区域内的气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指暴雨（雪）、干旱、大雾、霾、雷电、大风、低温、高温、冰雹、霜冻、寒潮和台风等所造成的灾害。
因气象因素引发的衍生、次生的地质灾害、森林火灾、植物病虫害、环境污染、流行疫情等灾害的防御工作，法律、行政法规有相关规定的，从其规定。
地域和事项 · 「本省行政区域内的气象灾害防御活动，适用本条例。」
-/
def domain_8d472559ef07_2 : Domain := ⟨"湖北省", "", "的气象灾害防御活动", false⟩
def check_8d472559ef07_2 := route domain_8d472559ef07_2
theorem rule_8d472559ef07_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8d472559ef07_2 p c fact other = .included ↔ territory domain_8d472559ef07_2 p c ∧
    fact domain_8d472559ef07_2.subject = .yes ∧ (domain_8d472559ef07_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8d472559ef07_2 p c fact other
example : check_8d472559ef07_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8d472559ef07_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8d472559ef07_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文
第二条　本条例适用于本省行政区域内水利工程的建设、运行、保护及其监督管理等活动。
本条例所称水利工程，是指具有防洪、排涝、防渍、农业灌溉、供水、水土保持、水力发电、引调水等功能的工程及其配套设施设备，包括堤防、水库（水电站）、水闸、泵站、渠道、航电枢纽、拦河坝、塘堰，以及灌区、蓄滞洪区工程和水文监测站（点）等。
法律、法规对长江三峡水利枢纽、葛洲坝水利枢纽、南水北调中线工程等有规定的，从其规定。
地域和事项 · 「本条例适用于本省行政区域内水利工程的建设、运行、保护及其监督管理等活动。」
-/
def domain_8fea2cc63fca_2 : Domain := ⟨"湖北省", "", "水利工程的建设、运行、保护及其监督管理等活动", false⟩
def check_8fea2cc63fca_2 := route domain_8fea2cc63fca_2
theorem rule_8fea2cc63fca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8fea2cc63fca_2 p c fact other = .included ↔ territory domain_8fea2cc63fca_2 p c ∧
    fact domain_8fea2cc63fca_2.subject = .yes ∧ (domain_8fea2cc63fca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8fea2cc63fca_2 p c fact other
example : check_8fea2cc63fca_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_8fea2cc63fca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8fea2cc63fca_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文
第七条　县级以上人民政府水行政主管部门负责本行政区域内水利工程的统一监督管理工作；其他有关部门按照各自职责做好水利工程管理相关工作。
水行政主管部门按照权限履行下列职责：
（一）水利工程相关规划的编制、实施和监督；
（二）推行水利工程运行管理标准化；
（三）水利工程防汛、抗旱、水资源等调度；
（四）水利工程建设和运行管理的安全监督；
（五）法律、法规规定的其他监督管理职责。
发展改革、司法行政、自然资源、住房和城乡建设、交通运输、农业农村、文化和旅游等行业主管部门对所管辖水利工程依法履行监督管理职责，保障水利工程安全，并协助、支持水行政主管部门开展统一监督管理工作。
分项义务 · 「水行政主管部门按照权限履行下列职责：」
-/
def check_8fea2cc63fca_7 := review .obligation 5
theorem rule_8fea2cc63fca_7 (xs : List Item) :
    check_8fea2cc63fca_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8fea2cc63fca_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8fea2cc63fca_7 (List.replicate 5 .yes) = .clear := by decide
example : check_8fea2cc63fca_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_8fea2cc63fca_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文
第九条　水利工程管理者履行下列职责：
（一）宣传贯彻执行有关法律、法规和方针政策；
（二）实施水利工程标准化管理；
（三）执行水利工程调度规程（方案）、调度运用计划、供用水计划和应急预案；
（四）执行防汛抗旱调度指令、水资源调度指令，做好工程蓄水保水、防汛抗旱、生态流量泄放等工作；
（五）组织开展日常巡查，做好水利工程及其设施设备的维修养护，保障水利工程安全运行；
（六）其他水资源、水环境、水生态相关工作。
分项义务 · 「水利工程管理者履行下列职责：」
-/
def check_8fea2cc63fca_9 := review .obligation 6
theorem rule_8fea2cc63fca_9 (xs : List Item) :
    check_8fea2cc63fca_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8fea2cc63fca_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8fea2cc63fca_9 (List.replicate 6 .yes) = .clear := by decide
example : check_8fea2cc63fca_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fea2cc63fca_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第二条　本条例适用于本省行政区域内的江河、湖泊、水库、运河、渠道、塘堰、水井等地表水体和地下水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内的江河、湖泊、水库、运河、渠道、塘堰、水井等地表水体和地下水体的污染防治。」
-/
def domain_11584eabb1f8_2 : Domain := ⟨"湖北省", "", "的江河、湖泊、水库、运河、渠道、塘堰、水井等地表水体和地下水体的污染防治", false⟩
def check_11584eabb1f8_2 := route domain_11584eabb1f8_2
theorem rule_11584eabb1f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11584eabb1f8_2 p c fact other = .included ↔ territory domain_11584eabb1f8_2 p c ∧
    fact domain_11584eabb1f8_2.subject = .yes ∧ (domain_11584eabb1f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11584eabb1f8_2 p c fact other
example : check_11584eabb1f8_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_11584eabb1f8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11584eabb1f8_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第十条　县级以上人民政府生态环境主管部门对水污染防治实施统一监督管理，依法履行下列职责：
（一）贯彻实施有关水污染防治的法律法规、政策措施；
（二）会同有关部门编制水生态环境保护规划；
（三）组织实施地方水污染物排放标准；
（四）会同有关部门编制饮用水水源保护区的划定方案；
（五）编制与调整水功能区划，提出水体限制排污总量意见，审批新建、改建、扩建进入地表水体的排污口的设置，监测、分析水功能区的水质状况；
（六）建立水环境监测网络，统一监测和定期发布水环境质量信息；
（七）编制水污染突发事件应急预案，调查处理水污染事件；
（八）开展水环境保护执法；
（九）法律法规规定的其他职责。
分项义务 · 「县级以上人民政府生态环境主管部门对水污染防治实施统一监督管理，依法履行下列职责：」
-/
def check_11584eabb1f8_10 := review .obligation 9
theorem rule_11584eabb1f8_10 (xs : List Item) :
    check_11584eabb1f8_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_11584eabb1f8_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_11584eabb1f8_10 (List.replicate 9 .yes) = .clear := by decide
example : check_11584eabb1f8_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_11584eabb1f8_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第十一条　县级以上人民政府对水污染防治负有监督管理职责的有关部门，依照规定履行下列职责：
（一）水行政主管部门负责编制与调整水资源保护规划；
（二）农业农村主管部门依法管理农药、化肥等农业投入品的使用，指导畜禽、水产养殖的水污染防治，推广测土配方施肥，发展生态农业，防治农业面源污染；
（三）城乡建设相关主管部门负责城乡垃圾处理，城镇污水集中处理设施及配套管网规划、建设和运营管理；
（四）卫生健康主管部门负责饮用水安全卫生的监督管理，监督医疗机构废水无害化处理，参与饮用水水源污染突发事故的预防及应急处置；
（五）自然资源主管部门负责勘探、采矿、开采地下水等过程中的水污染防治监督管理；
（六）交通运输主管部门对船舶污染水域的防治实施监督管理；
（七）林业主管部门负责湿地、水源涵养林、防护林的建设管理以及生态修复；
（八）发展改革、经济和信息化、公安、监察、文化和旅游、应急管理等其他主管部门根据各自职责对水污染防治实施监督管理。
分项义务 · 「县级以上人民政府对水污染防治负有监督管理职责的有关部门，依照规定履行下列职责：」
-/
def check_11584eabb1f8_11 := review .obligation 8
theorem rule_11584eabb1f8_11 (xs : List Item) :
    check_11584eabb1f8_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_11584eabb1f8_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_11584eabb1f8_11 (List.replicate 8 .yes) = .clear := by decide
example : check_11584eabb1f8_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_11584eabb1f8_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文
第十九条　编制区域或者流域开发建设规划，新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价。
有下列情形之一的，生态环境主管部门应当暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表，发展改革、自然资源等主管部门不得批准其建设，建设单位不得开工建设：
（一）超过重点水污染物排放总量控制指标或者未完成水环境质量改善目标的；
（二）重点保护水域水质未达到标准的；
（三）规划未依法进行生态环境影响评价的；
（四）开发区、工业园区生态环境保护基础设施不符合规定要求的；
（五）法律法规和国家、省规定的其他情形。
列举情形之一 · 「有下列情形之一的，生态环境主管部门应当暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表，发展改革、自然资源等主管部门不得批准其建设，建设单位不得开工建设：」
-/
def check_11584eabb1f8_19 := review .alternative 5
theorem rule_11584eabb1f8_19 (xs : List Item) :
    check_11584eabb1f8_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_11584eabb1f8_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_11584eabb1f8_19 (List.replicate 5 .no) = .clear := by decide
example : check_11584eabb1f8_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_11584eabb1f8_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文
第二十四条　从事河道采砂的单位和个人应当遵守下列规定：
（一）按照河道采砂许可确定的时间、地点、采砂控制量、开采范围、开采高程和作业方式等进行开采；
（二）设置采区边界标识，提供有关资料，接受监督检查；
（三）及时清运砂石、平整弃料堆体或者采砂坑槽；
（四）不得在河道管理范围内擅自设置砂场、堆积砂石或者弃料；
（五）不得违反有关通航安全规定，不得向航道和通航水域抛弃废弃物，不得妨碍航道畅通、损害通航条件；
（六）不得危及水工程、水文、桥梁、隧道、管线、环境保护等设施以及岸坡安全；
（七）法律、法规有关河道采砂的其他规定。
分项义务 · 「从事河道采砂的单位和个人应当遵守下列规定：」
-/
def check_4eae8bf072a2_24 := review .obligation 7
theorem rule_4eae8bf072a2_24 (xs : List Item) :
    check_4eae8bf072a2_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4eae8bf072a2_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4eae8bf072a2_24 (List.replicate 7 .yes) = .clear := by decide
example : check_4eae8bf072a2_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_4eae8bf072a2_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文
第八条　县级以上人民政府司法行政部门在法制宣传教育工作中履行下列职责：
（一）贯彻执行有关法制宣传教育的法律、法规，建立健全法制宣传教育工作制度；
（二）拟订本行政区域内法制宣传教育规划和年度计划；
（三）组织、协调法制宣传教育的培训、考试、考核和评比；
（四）总结、推广法制宣传教育经验；
（五）办理法制宣传教育工作的其他事项。
分项义务 · 「县级以上人民政府司法行政部门在法制宣传教育工作中履行下列职责：」
-/
def check_aee6523730c0_8 := review .obligation 5
theorem rule_aee6523730c0_8 (xs : List Item) :
    check_aee6523730c0_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aee6523730c0_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aee6523730c0_8 (List.replicate 5 .yes) = .clear := by decide
example : check_aee6523730c0_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_aee6523730c0_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第二条　本省行政区域内的法律援助活动，适用本条例。
本条例所称法律援助，是指县级以上人民政府在司法行政部门设立的法律援助机构，组织法律服务机构或者法律服务人员，依法为经济困难公民和其他符合法定条件的公民，无偿提供法律咨询、代理、刑事辩护等法律服务的活动。
法律服务机构包括律师事务所、基层法律服务所、公证机构、司法鉴定机构等。
法律服务人员包括法律援助专职律师、律师事务所律师、基层法律服务工作者、公证员、司法鉴定人和法律援助志愿者。
受援人，是指依法获得法律援助的公民。
地域和事项 · 「本省行政区域内的法律援助活动，适用本条例。」
-/
def domain_09bf010a5a0e_2 : Domain := ⟨"湖北省", "", "的法律援助活动", false⟩
def check_09bf010a5a0e_2 := route domain_09bf010a5a0e_2
theorem rule_09bf010a5a0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09bf010a5a0e_2 p c fact other = .included ↔ territory domain_09bf010a5a0e_2 p c ∧
    fact domain_09bf010a5a0e_2.subject = .yes ∧ (domain_09bf010a5a0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09bf010a5a0e_2 p c fact other
example : check_09bf010a5a0e_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_09bf010a5a0e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09bf010a5a0e_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第二十条　公民申请法律援助应当提供下列材料：
（一）身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
（二）经济困难承诺书；
（三）与申请法律援助事项有关的材料。
经济困难承诺书应当载明申请人家庭人口状况、就业状况、家庭财产、家庭人均收入等信息。
分项义务 · 「公民申请法律援助应当提供下列材料：」
-/
def check_09bf010a5a0e_20 := review .obligation 3
theorem rule_09bf010a5a0e_20 (xs : List Item) :
    check_09bf010a5a0e_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_09bf010a5a0e_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_09bf010a5a0e_20 (List.replicate 3 .yes) = .clear := by decide
example : check_09bf010a5a0e_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_09bf010a5a0e_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第二十九条　法律服务人员遇有下列情形之一的，应当向法律援助机构报告，法律援助机构经审查核实的，应当终止该项法律援助：
（一）以欺骗、隐瞒事实或者其他不正当手段申请获得法律援助的；
（二）先行提供法律援助时，发现受援人不符合法律援助条件的；
（三）受援人的经济状况发生变化，不再符合法律援助条件的；
（四）案件终止审理或者已被撤销的；
（五）受援人另行委托律师或者其他代理人的；
（六）受援人要求终止法律援助的；
（七）受援人隐瞒与法律援助案件有关的情况，不协助、不配合法律援助机构和法律服务人员，使法律援助工作难以继续开展的。
终止法律援助的，应当书面告知受援人，并说明理由。受援人有异议的，可以按照本条例第二十五条的规定申请复查。
列举情形之一 · 「法律服务人员遇有下列情形之一的，应当向法律援助机构报告，法律援助机构经审查核实的，应当终止该项法律援助：」
-/
def check_09bf010a5a0e_29 := review .alternative 7
theorem rule_09bf010a5a0e_29 (xs : List Item) :
    check_09bf010a5a0e_29 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_09bf010a5a0e_29 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_09bf010a5a0e_29 (List.replicate 7 .no) = .clear := by decide
example : check_09bf010a5a0e_29 (List.replicate 7 .unknown) = .pending := by decide
example : check_09bf010a5a0e_29 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文
第三十条　法律服务人员从事法律援助应当恪守职业道德和执业纪律，依法维护受援人的合法权益，并不得实施下列行为：
（一）无正当理由拒绝接受、拖延或者擅自终止实施法律援助；
（二）向受援人收取财物或者牟取其他不正当利益；
（三）对受援人隐瞒法律援助案件的进展情况；
（四）泄露当事人的隐私。
分项禁止 · 「法律服务人员从事法律援助应当恪守职业道德和执业纪律，依法维护受援人的合法权益，并不得实施下列行为：」
-/
def check_09bf010a5a0e_30 := review .prohibition 4
theorem rule_09bf010a5a0e_30 (xs : List Item) :
    check_09bf010a5a0e_30 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_09bf010a5a0e_30 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_09bf010a5a0e_30 (List.replicate 4 .no) = .clear := by decide
example : check_09bf010a5a0e_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_09bf010a5a0e_30 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文
第五十条　任何单位和个人不得实施下列行为：
（一）使用虚假证明材料骗领居住证；
（二）出租、出借、转让居住证；
（三）非法扣押他人居住证；
（四）冒用他人居住证或者使用骗领的居住证；
（五）购买、出售、使用伪造、变造的居住证。
除公安机关人民警察依法执行职务外，任何单位和个人不得收缴或者扣押居住证。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_176346ce7c47_50 := review .prohibition 5
theorem rule_176346ce7c47_50 (xs : List Item) :
    check_176346ce7c47_50 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_176346ce7c47_50 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_176346ce7c47_50 (List.replicate 5 .no) = .clear := by decide
example : check_176346ce7c47_50 (List.replicate 5 .unknown) = .pending := by decide
example : check_176346ce7c47_50 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第二十一条　供水、供电、供气、供热、有线电视、通信、邮政、殡葬等行业经营者不得有下列行为：
（一）无合法依据，拒绝、终止、中断、延迟向消费者提供商品或者服务；
（二）擅自增加收费项目或者提高收费标准；
（三）收取押金或者保证金；
（四）强制消费者购买其指定的商品或者服务；
（五）违背消费者意愿搭售商品，或者在交易时附加其他不合理的条件。
经营者因检查、维护等确需中断、延迟服务的，应当按照规定的时间提前告知消费者；没有规定时间的，应当至少提前三日以合理方式告知。
分项禁止 · 「供水、供电、供气、供热、有线电视、通信、邮政、殡葬等行业经营者不得有下列行为：」
-/
def check_95bd2cc527c3_21 := review .prohibition 5
theorem rule_95bd2cc527c3_21 (xs : List Item) :
    check_95bd2cc527c3_21 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_95bd2cc527c3_21 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_95bd2cc527c3_21 (List.replicate 5 .no) = .clear := by decide
example : check_95bd2cc527c3_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_95bd2cc527c3_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文
第四十条　消费者委员会应当依法保护消费者合法权益，除履行《中华人民共和国消费者权益保护法》所规定的公益性职责以外，还应当履行下列职责：
（一）开展消费知识教育，宣传有关消费者权益保护的法律法规，帮助消费者提高自我保护能力；
（二）对商品和服务的质量、价格、售后服务以及消费者意见进行调查、比较试验和分析，并公布结果；
（三）向政府及有关行政部门反映消费者的意见，提出建议；
（四）针对商品、服务质量等领域存在的影响消费者合法权益的突出问题，约谈有关经营者；
（五）发布消费者投诉分析报告，并向社会披露消费者投诉情况；
（六）建立健全消费维权志愿者注册登记、管理培训、考核评价、激励表彰等制度，为消费维权志愿者提供服务。
分项义务 · 「消费者委员会应当依法保护消费者合法权益，除履行《中华人民共和国消费者权益保护法》所规定的公益性职责以外，还应当履行下列职责：」
-/
def check_95bd2cc527c3_40 := review .obligation 6
theorem rule_95bd2cc527c3_40 (xs : List Item) :
    check_95bd2cc527c3_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_95bd2cc527c3_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_95bd2cc527c3_40 (List.replicate 6 .yes) = .clear := by decide
example : check_95bd2cc527c3_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_95bd2cc527c3_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第二条　本省行政区域内的消防以及相关应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内的消防以及相关应急救援工作，适用本条例。」
-/
def domain_0292a1a33743_2 : Domain := ⟨"湖北省", "", "的消防以及相关应急救援工作", false⟩
def check_0292a1a33743_2 := route domain_0292a1a33743_2
theorem rule_0292a1a33743_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0292a1a33743_2 p c fact other = .included ↔ territory domain_0292a1a33743_2 p c ∧
    fact domain_0292a1a33743_2.subject = .yes ∧ (domain_0292a1a33743_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0292a1a33743_2 p c fact other
example : check_0292a1a33743_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_0292a1a33743_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0292a1a33743_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文
第二十二条　建设工程施工现场的消防安全管理由施工单位负责。施工现场应当符合下列规定：
（一）疏散通道、安全出口、消防车通道畅通；
（二）配备相应种类、数量的消防器材并确保完好有效；
（三）铺设与施工进度相适应的临时消防水源，安装消火栓；
（四）办公场所、员工集体宿舍与作业区应当分开设置，并保持安全距离。
施工单位不得在尚未竣工的建筑物内设置员工集体宿舍。
分项义务 · 「施工现场应当符合下列规定：」
-/
def check_0292a1a33743_22 := review .obligation 4
theorem rule_0292a1a33743_22 (xs : List Item) :
    check_0292a1a33743_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0292a1a33743_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0292a1a33743_22 (List.replicate 4 .yes) = .clear := by decide
example : check_0292a1a33743_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_0292a1a33743_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第二条　本条例适用于本省行政区域内涉案财物的价格认定工作。法律、法规另有规定的，从其规定。
地域及另有规定 · 「本条例适用于本省行政区域内涉案财物的价格认定工作。法律、法规另有规定的，从其规定。」
-/
def domain_b5ad06b48b6d_2 : Domain := ⟨"湖北省", "", "涉案财物的价格认定工作", true⟩
def check_b5ad06b48b6d_2 := route domain_b5ad06b48b6d_2
theorem rule_b5ad06b48b6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5ad06b48b6d_2 p c fact other = .included ↔ territory domain_b5ad06b48b6d_2 p c ∧
    fact domain_b5ad06b48b6d_2.subject = .yes ∧ (domain_b5ad06b48b6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5ad06b48b6d_2 p c fact other
example : check_b5ad06b48b6d_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_b5ad06b48b6d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5ad06b48b6d_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_b5ad06b48b6d_2 "湖北省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_b5ad06b48b6d_2 "湖北省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第八条　有下列情形之一的，价格认定工作人员应当自行回避，提出机关、当事人、利害关系人有权申请其回避：
（一）价格认定人员是案件当事人、代理人或者当事人、代理人的近亲属；
（二）价格认定人员或者其近亲属与案件有利害关系；
（三）其他可能影响价格认定客观公正的情形。
价格认定工作人员的回避由县级以上人民政府价格主管部门负责人决定。
县级以上人民政府价格主管部门决定受理价格认定协助申请后，应当及时将价格认定人员相关信息告知提出机关，提出机关应当及时告知当事人、利害关系人有关情况。
列举情形之一 · 「有下列情形之一的，价格认定工作人员应当自行回避，提出机关、当事人、利害关系人有权申请其回避：」
-/
def check_b5ad06b48b6d_8 := review .alternative 3
theorem rule_b5ad06b48b6d_8 (xs : List Item) :
    check_b5ad06b48b6d_8 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b5ad06b48b6d_8 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b5ad06b48b6d_8 (List.replicate 3 .no) = .clear := by decide
example : check_b5ad06b48b6d_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_b5ad06b48b6d_8 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第十条　提出机关应当如实、全面提供有关情况和资料，出具价格认定协助书，并加盖单位公章。
价格认定协助书应当包括下列内容：
（一）价格认定的目的；
（二）价格认定标的的名称、数量以及质量等基本情况；
（三）价格认定标的所处不同环节、区域以及其他特定情况的价格限定；
（四）价格认定的基准日；
（五）提供材料的名称、份数；
（六）提出协助的日期；
（七）提出机关的名称、联系地址、联系人、联系方式；
（八）其他需要说明的情况。
分项义务 · 「价格认定协助书应当包括下列内容：」
-/
def check_b5ad06b48b6d_10 := review .obligation 8
theorem rule_b5ad06b48b6d_10 (xs : List Item) :
    check_b5ad06b48b6d_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b5ad06b48b6d_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b5ad06b48b6d_10 (List.replicate 8 .yes) = .clear := by decide
example : check_b5ad06b48b6d_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_b5ad06b48b6d_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第十九条　价格认定结论书应当载明下列内容：
（一）提出机关的名称；
（二）价格认定的目的、内容、范围和基准日；
（三）价格认定的依据、方法和过程，并说明理由；
（四）价格认定结论；
（五）价格认定结论的复核申请期限；
（六）其他需要说明的情况。
价格认定结论书应当具明日期，并加盖单位公章。
分项义务 · 「价格认定结论书应当载明下列内容：」
-/
def check_b5ad06b48b6d_19 := review .obligation 6
theorem rule_b5ad06b48b6d_19 (xs : List Item) :
    check_b5ad06b48b6d_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b5ad06b48b6d_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b5ad06b48b6d_19 (List.replicate 6 .yes) = .clear := by decide
example : check_b5ad06b48b6d_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5ad06b48b6d_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第二十条　有下列情形之一的，县级以上人民政府价格主管部门应当中止涉案财物价格认定：
（一）提出机关书面提出中止价格认定申请；
（二）提出机关不能按照规定或者约定时间提供相关资料；
（三）其他原因导致价格认定暂时无法正常进行。
中止价格认定的，县级以上人民政府价格主管部门应当向提出机关出具价格认定中止通知书。中止价格认定的原因消除后，应当恢复价格认定程序。
列举情形之一 · 「有下列情形之一的，县级以上人民政府价格主管部门应当中止涉案财物价格认定：」
-/
def check_b5ad06b48b6d_20 := review .alternative 3
theorem rule_b5ad06b48b6d_20 (xs : List Item) :
    check_b5ad06b48b6d_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_b5ad06b48b6d_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_b5ad06b48b6d_20 (List.replicate 3 .no) = .clear := by decide
example : check_b5ad06b48b6d_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_b5ad06b48b6d_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文
第二十一条　有下列情形之一的，县级以上人民政府价格主管部门应当终止价格认定：
（一）提出机关书面提出终止价格认定申请；
（二）提出机关提供的资料不完整、不充分，且不能补正；
（三）因不可抗力致使价格认定无法继续进行；
（四）其他原因导致价格认定工作需要终止。
终止价格认定的，县级以上人民政府价格主管部门应当向提出机关出具价格认定终止通知书，并退还相关资料。
列举情形之一 · 「有下列情形之一的，县级以上人民政府价格主管部门应当终止价格认定：」
-/
def check_b5ad06b48b6d_21 := review .alternative 4
theorem rule_b5ad06b48b6d_21 (xs : List Item) :
    check_b5ad06b48b6d_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b5ad06b48b6d_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b5ad06b48b6d_21 (List.replicate 4 .no) = .clear := by decide
example : check_b5ad06b48b6d_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_b5ad06b48b6d_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文
第二条　本条例适用于本省行政区域内清江流域水生态环境的保护活动。
本条例所称清江流域，是指恩施土家族苗族自治州的利川市、恩施市、建始县、巴东县、咸丰县、宣恩县、鹤峰县，宜昌市的长阳土家族自治县、五峰土家族自治县、宜都市境内清江干流及其支流汇水面积内的水域和陆域。
地域和事项 · 「本条例适用于本省行政区域内清江流域水生态环境的保护活动。」
-/
def domain_c29499afb362_2 : Domain := ⟨"湖北省", "", "清江流域水生态环境的保护活动", false⟩
def check_c29499afb362_2 := route domain_c29499afb362_2
theorem rule_c29499afb362_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c29499afb362_2 p c fact other = .included ↔ territory domain_c29499afb362_2 p c ∧
    fact domain_c29499afb362_2.subject = .yes ∧ (domain_c29499afb362_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c29499afb362_2 p c fact other
example : check_c29499afb362_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_c29499afb362_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c29499afb362_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文
第二十六条　车用燃气经营企业除应当遵守本条例第二十条规定外，还应当遵守下列规定：（一）加气前主动提醒和确认驾驶员熄灭发动机，引导乘客离开车辆到安全区域等候；（二）不得向无使用登记证或者与使用登记信息不一致的车用气瓶加气；（三）不得向超过检验期限或者经检验不符合安全技术规范要求的车用气瓶加气；（四）不得向车用气瓶以外的其他气瓶或者装置加气；（五）法律、法规的其他规定。
分项义务 · 「车用燃气经营企业除应当遵守本条例第二十条规定外，还应当遵守下列规定：」
-/
def check_1b1bd60fbc4c_26 := review .obligation 5
theorem rule_1b1bd60fbc4c_26 (xs : List Item) :
    check_1b1bd60fbc4c_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1b1bd60fbc4c_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1b1bd60fbc4c_26 (List.replicate 5 .yes) = .clear := by decide
example : check_1b1bd60fbc4c_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_1b1bd60fbc4c_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第二条　本条例适用于本省行政区域内的物业服务及其监督管理活动。
本条例所称物业服务，是指业主自行或者通过选聘物业服务企业等形式，对房屋及其配套设施设备和相关场地进行维修、养护和管理，维护物业区域内环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本省行政区域内的物业服务及其监督管理活动。」
-/
def domain_298c3d502484_2 : Domain := ⟨"湖北省", "", "的物业服务及其监督管理活动", false⟩
def check_298c3d502484_2 := route domain_298c3d502484_2
theorem rule_298c3d502484_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_298c3d502484_2 p c fact other = .included ↔ territory domain_298c3d502484_2 p c ∧
    fact domain_298c3d502484_2.subject = .yes ∧ (domain_298c3d502484_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_298c3d502484_2 p c fact other
example : check_298c3d502484_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_298c3d502484_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_298c3d502484_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第四条　县级以上人民政府房产行政主管部门负责本行政区域内物业服务活动的监督管理工作，依法履行下列职责：
（一）对物业服务企业服务质量进行监督管理；
（二）对物业服务企业组织开展信用评价；
（三）对物业服务企业及其从业人员、业主委员会进行业务指导、培训和监督管理；
（四）对物业的使用与维护进行监督管理；
（五）对物业承接查验、物业服务企业退出交接活动进行指导和监督；
（六）对住宅专项维修资金的交存、使用进行监督管理；
（七）建立、维护物业服务和管理电子信息平台；
（八）处理物业服务活动中的投诉；
（九）法律、法规规定的其他职责。
县级以上人民政府城乡规划、建设、公安、民政、生态环境、城市管理、市场监督管理等行政主管部门，按照各自职责共同做好物业服务监督管理工作。
分项义务 · 「县级以上人民政府房产行政主管部门负责本行政区域内物业服务活动的监督管理工作，依法履行下列职责：」
-/
def check_298c3d502484_4 := review .obligation 9
theorem rule_298c3d502484_4 (xs : List Item) :
    check_298c3d502484_4 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_298c3d502484_4 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_298c3d502484_4 (List.replicate 9 .yes) = .clear := by decide
example : check_298c3d502484_4 (List.replicate 9 .unknown) = .pending := by decide
example : check_298c3d502484_4 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第二十六条　业主大会定期会议由业主委员会按照业主大会议事规则的规定组织召开。有下列情形之一的，业主委员会应当组织召开业主大会临时会议：
（一）业主委员会半数以上委员或者百分之二十以上业主提议的；
（二）需要提前终止物业服务合同或者重新选聘物业服务企业的；
（三）业主公约或者管理规约、业主大会议事规则规定的其他情形。
业主委员会不履行组织召开业主大会会议义务的，街道办事处、乡镇人民政府应当责令业主委员会三十日内组织召开；业主委员会逾期仍不组织召开的，由街道办事处、乡镇人民政府组织召开。
列举情形之一 · 「有下列情形之一的，业主委员会应当组织召开业主大会临时会议：」
-/
def check_298c3d502484_26 := review .alternative 3
theorem rule_298c3d502484_26 (xs : List Item) :
    check_298c3d502484_26 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_298c3d502484_26 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_298c3d502484_26 (List.replicate 3 .no) = .clear := by decide
example : check_298c3d502484_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_298c3d502484_26 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第二十九条　业主委员会应当履行下列职责：
（一）执行业主大会的决定和决议；
（二）召集业主大会会议，定期向业主大会报告工作，并在物业区域内显著位置公布书面报告，接受业主询问；
（三）根据业主大会决定，代表业主与业主大会选聘或者续聘的物业服务企业签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，监督物业服务企业履行物业服务合同，协调处理物业服务活动中的相关问题，维护业主合法权益；
（五）督促业主、物业使用人遵守业主公约或者管理规约，调解因物业使用、维护和管理产生的纠纷；
（六）组织、监督住宅专项维修资金的筹集和使用；
（七）根据业主大会决定或者授权，决定共用部位、共用设施设备的经营方式和所得收益的管理、分配、使用，并公布经营所得收益和支出情况；
（八）配合街道办事处、乡镇人民政府、居（村）民委员会、公安机关等做好物业区域内的社会治安、社区建设和公益宣传等工作；
（九）法律、法规和业主公约或者管理规约规定的其他职责。
业主委员会会议应当有过半数的委员出席，作出的决定应当经全体委员过半数同意。
分项义务 · 「业主委员会应当履行下列职责：」
-/
def check_298c3d502484_29 := review .obligation 9
theorem rule_298c3d502484_29 (xs : List Item) :
    check_298c3d502484_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_298c3d502484_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_298c3d502484_29 (List.replicate 9 .yes) = .clear := by decide
example : check_298c3d502484_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_298c3d502484_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第三十条　业主委员会委员不得有下列行为：
（一）拒绝或者放弃履行委员职责；
（二）挪用、侵占业主共有财产；
（三）利用职务之便接受减免物业服务费、停车费，以及索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益、报酬；
（四）打击、报复、诽谤、陷害有关投诉、举报人；
（五）泄露业主信息或者将业主信息用于与物业服务无关的活动；
（六）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会委员违反前款规定的，街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会决定终止其委员职务。
分项禁止 · 「业主委员会委员不得有下列行为：」
-/
def check_298c3d502484_30 := review .prohibition 6
theorem rule_298c3d502484_30 (xs : List Item) :
    check_298c3d502484_30 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_298c3d502484_30 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_298c3d502484_30 (List.replicate 6 .no) = .clear := by decide
example : check_298c3d502484_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_298c3d502484_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第三十七条　物业服务企业在物业服务活动中应当履行下列义务：
（一）按照物业服务合同、国家有关物业服务的规范提供物业服务；
（二）在业主、物业使用人使用物业前，将物业的共用部位、共用设施设备的使用方法、维护要求、注意事项等有关规定书面告知业主、物业使用人；
（三）落实安防人员、设施及安保措施，确保安防监控设施正常运转，按照法律、法规规定和物业服务合同约定做好物业区域内的安全防范工作；
（四）维护物业区域环境卫生，引导业主进行垃圾分类处理；
（五）定期对物业的共用部位、共用设施设备进行养护，按照物业服务合同约定组织维修；
（六）做好物业维修、养护、更新及其费用收支的各项记录，妥善保管物业档案资料和有关财务账册，建立物业服务信息平台，为业主提供免费查询服务；
（七）实行二十四小时值班制，建立和完善物业服务工作应急预案，及时处理物业服务中的突发事件；
（八）听取业主委员会、业主、物业使用人的意见，改进和完善物业服务；
（九）法律、法规规定和物业服务合同约定的其他义务。
物业服务企业不得以业主拖欠物业服务费用、不配合管理等理由，减少服务内容，降低服务质量，中断或者以限时限量等方式变相中断供水、供电、供气、供热，以及实施损害业主合法权益的其他行为。
分项义务 · 「物业服务企业在物业服务活动中应当履行下列义务：」
-/
def check_298c3d502484_37 := review .obligation 9
theorem rule_298c3d502484_37 (xs : List Item) :
    check_298c3d502484_37 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_298c3d502484_37 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_298c3d502484_37 (List.replicate 9 .yes) = .clear := by decide
example : check_298c3d502484_37 (List.replicate 9 .unknown) = .pending := by decide
example : check_298c3d502484_37 (List.replicate 8 .no) = .wrongCount := by decide

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文
第五十七条　物业区域内禁止下列行为：
（一）损坏或者擅自改变房屋承重结构、主体结构和门窗位置，超荷载存放物品；
（二）将没有防水功能的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的客厅、厨房、卧室、书房的上方；
（三）违法建设建筑物、构筑物，破坏、擅自改变房屋外貌或者擅自改变架空层、设备层等共用部位、共用设施设备规划用途；
（四）擅自占用、挖掘物业区域内道路、场地，损毁树木、绿地；
（五）违反安全标准存放易燃、易爆、剧毒、放射性等危险物品，擅自占压、迁移燃气管道，损坏或者擅自停用公共消防设施和器材，妨碍公共通道、安全出口、消防通道畅通；
（六）随意弃置垃圾、排放污水、高空抛物或者露天焚烧杂物，制造超过规定标准的噪声、振动、光源等；
（七）擅自架设电线、电缆，在建筑物、构筑物上悬挂、张贴、涂写、刻画，在楼道等业主共用部位堆放物品；
（八）违反规定停放车辆；
（九）违反规定出租房屋；
（十）违反规定饲养动物或者种植植物；
（十一）法律、法规和业主公约或者管理规约禁止的其他行为。
有前款所列行为的，物业服务企业应当及时劝阻、制止，并向业主委员会和建设、公安、生态环境、城市管理等有关行政主管部门报告，有关行政主管部门应当依法处理。
分项禁止 · 「物业区域内禁止下列行为：」
-/
def check_298c3d502484_57 := review .prohibition 11
theorem rule_298c3d502484_57 (xs : List Item) :
    check_298c3d502484_57 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_298c3d502484_57 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_298c3d502484_57 (List.replicate 11 .no) = .clear := by decide
example : check_298c3d502484_57 (List.replicate 11 .unknown) = .pending := by decide
example : check_298c3d502484_57 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第二条　本省行政区域内电力设施的建设与保护活动，适用本条例。
本条例所称电力设施包括发电设施、变电设施、电力线路设施以及电力调度设施、电力通信设施、电力市场交易设施等有关辅助设施。
地域和事项 · 「本省行政区域内电力设施的建设与保护活动，适用本条例。」
-/
def domain_1bdfdbe77caf_2 : Domain := ⟨"湖北省", "", "电力设施的建设与保护活动", false⟩
def check_1bdfdbe77caf_2 := route domain_1bdfdbe77caf_2
theorem rule_1bdfdbe77caf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1bdfdbe77caf_2 p c fact other = .included ↔ territory domain_1bdfdbe77caf_2 p c ∧
    fact domain_1bdfdbe77caf_2.subject = .yes ∧ (domain_1bdfdbe77caf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1bdfdbe77caf_2 p c fact other
example : check_1bdfdbe77caf_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_1bdfdbe77caf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1bdfdbe77caf_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第二十六条　任何单位和个人不得从事下列危害电力线路设施的行为：
（一）直接或者操作其他物体碰触电力线路设施；
（二）擅自在杆塔上张贴广告标语、悬挂广告牌及其他缆线和标志物；
（三）在电力线路设施300米内放风筝或者升放无人驾驶自由气球、系留气球；
（四）擅自攀爬变压器台架、杆塔和拉线；
（五）损坏、擅自移动电力线路上的电气设备及通信设施；
（六）擅自占用电缆通（管）道及其他管线敷设各类缆线；
（七）其他危害行为。
分项禁止 · 「任何单位和个人不得从事下列危害电力线路设施的行为：」
-/
def check_1bdfdbe77caf_26 := review .prohibition 7
theorem rule_1bdfdbe77caf_26 (xs : List Item) :
    check_1bdfdbe77caf_26 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_1bdfdbe77caf_26 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_1bdfdbe77caf_26 (List.replicate 7 .no) = .clear := by decide
example : check_1bdfdbe77caf_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_1bdfdbe77caf_26 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文
第三十一条　在电力设施保护区外，进行可能危及架空电力线路杆塔、拉线基础安全的作业时，应当遵守下列规定：
（一）不得影响杆塔、拉线基础的稳定，可能导致基础不稳定的，有关单位和个人应当修筑符合技术标准或者安全要求的加固护坡；
（二）不得损坏电力设施接地装置或者改变其埋设深度。
分项义务 · 「在电力设施保护区外，进行可能危及架空电力线路杆塔、拉线基础安全的作业时，应当遵守下列规定：」
-/
def check_1bdfdbe77caf_31 := review .obligation 2
theorem rule_1bdfdbe77caf_31 (xs : List Item) :
    check_1bdfdbe77caf_31 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_1bdfdbe77caf_31 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_1bdfdbe77caf_31 (List.replicate 2 .yes) = .clear := by decide
example : check_1bdfdbe77caf_31 (List.replicate 2 .unknown) = .pending := by decide
example : check_1bdfdbe77caf_31 (List.replicate 1 .no) = .wrongCount := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第二条　本条例适用于本省行政区域内电梯生产（包括设计、制造、安装、改造、修理）、经营、使用管理、维护保养、检验检测、既有住宅加装电梯及其监督管理等活动。
本条例所称电梯，包括载人（货）电梯、自动扶梯和自动人行道等。具体范围按照国务院批准的特种设备目录确定。
地域和事项 · 「本条例适用于本省行政区域内电梯生产（包括设计、制造、安装、改造、修理）、经营、使用管理、维护保养、检验检测、既有住宅加装电梯及其监督管理等活动。」
-/
def domain_12ea15f0c5c4_2 : Domain := ⟨"湖北省", "", "电梯生产（包括设计、制造、安装、改造、修理）、经营、使用管理、维护保养、检验检测、既有住宅加装电梯及其监督管理等活动", false⟩
def check_12ea15f0c5c4_2 := route domain_12ea15f0c5c4_2
theorem rule_12ea15f0c5c4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_12ea15f0c5c4_2 p c fact other = .included ↔ territory domain_12ea15f0c5c4_2 p c ∧
    fact domain_12ea15f0c5c4_2.subject = .yes ∧ (domain_12ea15f0c5c4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_12ea15f0c5c4_2 p c fact other
example : check_12ea15f0c5c4_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_12ea15f0c5c4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_12ea15f0c5c4_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第十七条　电梯使用管理单位应当按照国家有关规定予以明确；未明确使用管理单位的电梯不得使用。
电梯使用管理单位应当履行下列义务：
（一）按照规定配备安全管理人员，并组织开展安全教育和技能培训；
（二）按照规定办理电梯使用登记等手续，并妥善保管电梯档案；
（三）保持电梯井道、底坑、机房等干燥、无渗漏水，确保达到电梯安全运行的温度、湿度、照明等环境要求；
（四）电梯轿厢和井道内无线通信信号未有效覆盖的，向有关通信运营企业报装无线通信设施并提供便利条件；
（五）建立电梯安全管理值班制度，对电梯使用情况进行日常巡查，发现非正常使用电梯的，及时予以劝阻；
（六）在电梯轿厢等显著位置张贴有效的使用标志、应急处置标识、安全警示标志等，确保电梯紧急报警装置、紧急停止装置有效可靠，电梯紧急报警装置随时与安全管理值班人员实现有效联系；
（七）配合做好电梯检验工作，并按照相关技术规范要求对电梯进行自行检测；
（八）发现电梯存在严重事故隐患或者严重故障时，立即停止使用电梯，在电梯出入口的显著位置设置停用标志，采取有效防护措施，并及时消除安全隐患；
（九）委托具备相应资质的单位实施电梯改造、修理；
（十）法律、法规规定的其他义务。
电梯使用管理单位发生变更的，原使用管理单位应当配合新使用管理单位办理变更登记，并及时移交电梯档案等资料。
分项义务 · 「电梯使用管理单位应当履行下列义务：」
-/
def check_12ea15f0c5c4_17 := review .obligation 10
theorem rule_12ea15f0c5c4_17 (xs : List Item) :
    check_12ea15f0c5c4_17 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_12ea15f0c5c4_17 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_12ea15f0c5c4_17 (List.replicate 10 .yes) = .clear := by decide
example : check_12ea15f0c5c4_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_12ea15f0c5c4_17 (List.replicate 9 .no) = .wrongCount := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第十九条　电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，服从电梯使用管理单位的管理，禁止下列行为：
（一）采用非正常手段开启电梯层门、轿门；
（二）非紧急情况下使用紧急停止装置；
（三）拆除、破坏电梯的使用标志、应急处置标识、安全警示标志、紧急报警装置、安全部件及其他附属设施；
（四）在电梯内打闹、蹦跳、吸烟、吐痰、扔垃圾、乱涂乱画，或者在运行的自动扶梯、自动人行道上攀爬、逆行以及在其出入口滞留；
（五）携带电动自行车、电动摩托车或者其电池等可能影响电梯安全的物品；
（六）携带烈性犬、大型犬，或者携带犬只未采取戴嘴套、装入犬袋（笼）等安全措施；
（七）其他危及电梯安全运行的行为。
不能辨认或者不能控制自己行为的精神障碍患者、智力障碍者等使用电梯，应当有监护人或者其他随行人员陪护。
分项禁止 · 「电梯乘用人应当安全、文明使用电梯，遵守电梯安全注意事项和警示标志的要求，服从电梯使用管理单位的管理，禁止下列行为：」
-/
def check_12ea15f0c5c4_19 := review .prohibition 7
theorem rule_12ea15f0c5c4_19 (xs : List Item) :
    check_12ea15f0c5c4_19 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_12ea15f0c5c4_19 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_12ea15f0c5c4_19 (List.replicate 7 .no) = .clear := by decide
example : check_12ea15f0c5c4_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_12ea15f0c5c4_19 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第二十六条　电梯维护保养单位发现电梯使用管理单位有下列情形之一的，应当及时向市场监督管理部门报告：
（一）使用未经检验检测或者经检验检测不符合要求的电梯；
（二）使用未依法办理使用登记的电梯；
（三）使用存在严重事故隐患、严重故障或者已经报停、报废的电梯；
（四）其他严重危及电梯使用安全的情形。
市场监督管理部门接到报告后，应当及时予以处理。
列举情形之一 · 「电梯维护保养单位发现电梯使用管理单位有下列情形之一的，应当及时向市场监督管理部门报告：」
-/
def check_12ea15f0c5c4_26 := review .alternative 4
theorem rule_12ea15f0c5c4_26 (xs : List Item) :
    check_12ea15f0c5c4_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_12ea15f0c5c4_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_12ea15f0c5c4_26 (List.replicate 4 .no) = .clear := by decide
example : check_12ea15f0c5c4_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_12ea15f0c5c4_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第二十八条　电梯有下列情形之一的，电梯使用管理单位应当委托电梯检验检测机构开展安全评估：
（一）发生安全事故或者故障率高；
（二）遭受水灾、火灾、雷击、地震等灾害，影响电梯安全运行；
（三）法律、法规规定的其他情形。
电梯安全评估具体办法由省人民政府市场监督管理部门制定。
列举情形之一 · 「电梯有下列情形之一的，电梯使用管理单位应当委托电梯检验检测机构开展安全评估：」
-/
def check_12ea15f0c5c4_28 := review .alternative 3
theorem rule_12ea15f0c5c4_28 (xs : List Item) :
    check_12ea15f0c5c4_28 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_12ea15f0c5c4_28 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_12ea15f0c5c4_28 (List.replicate 3 .no) = .clear := by decide
example : check_12ea15f0c5c4_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_12ea15f0c5c4_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文
第二十九条　电梯检验检测机构应当履行下列义务：
（一）不得转包分包，或者以授权、委托、挂靠等方式变相转包分包电梯检验检测或者安全评估业务；
（二）及时完成检验检测或者安全评估工作，出具客观真实的报告；
（三）发现电梯存在一般事故隐患的，应当及时书面告知电梯使用管理单位；存在严重事故隐患的，应当立即通知电梯使用管理单位停止使用电梯，同时向市场监督管理部门报告；
（四）法律、法规规定的其他义务。
分项义务 · 「电梯检验检测机构应当履行下列义务：」
-/
def check_12ea15f0c5c4_29 := review .obligation 4
theorem rule_12ea15f0c5c4_29 (xs : List Item) :
    check_12ea15f0c5c4_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_12ea15f0c5c4_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_12ea15f0c5c4_29 (List.replicate 4 .yes) = .clear := by decide
example : check_12ea15f0c5c4_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_12ea15f0c5c4_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文
第二条　本条例适用于本省行政区域内畜禽繁育、饲养、经营、运输、屠宰、畜禽遗传资源保护利用及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内畜禽繁育、饲养、经营、运输、屠宰、畜禽遗传资源保护利用及其管理活动。」
-/
def domain_84aaa05e14de_2 : Domain := ⟨"湖北省", "", "畜禽繁育、饲养、经营、运输、屠宰、畜禽遗传资源保护利用及其管理活动", false⟩
def check_84aaa05e14de_2 := route domain_84aaa05e14de_2
theorem rule_84aaa05e14de_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84aaa05e14de_2 p c fact other = .included ↔ territory domain_84aaa05e14de_2 p c ∧
    fact domain_84aaa05e14de_2.subject = .yes ∧ (domain_84aaa05e14de_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84aaa05e14de_2 p c fact other
example : check_84aaa05e14de_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_84aaa05e14de_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84aaa05e14de_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文
第二条　本条例适用于本省行政区域内知识产权创造、运用、保护、管理、服务及其相关活动。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
法律、行政法规对前款所列知识产权的范围、归属、转让、使用等有规定的，从其规定。
地域和事项 · 「本条例适用于本省行政区域内知识产权创造、运用、保护、管理、服务及其相关活动。」
-/
def domain_770b46c47394_2 : Domain := ⟨"湖北省", "", "知识产权创造、运用、保护、管理、服务及其相关活动", false⟩
def check_770b46c47394_2 := route domain_770b46c47394_2
theorem rule_770b46c47394_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_770b46c47394_2 p c fact other = .included ↔ territory domain_770b46c47394_2 p c ∧
    fact domain_770b46c47394_2.subject = .yes ∧ (domain_770b46c47394_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_770b46c47394_2 p c fact other
example : check_770b46c47394_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_770b46c47394_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_770b46c47394_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文
第二条　本条例适用于本省行政区域内的磷石膏污染防治及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的磷石膏污染防治及其相关活动。」
-/
def domain_218f6b4eadcd_2 : Domain := ⟨"湖北省", "", "的磷石膏污染防治及其相关活动", false⟩
def check_218f6b4eadcd_2 := route domain_218f6b4eadcd_2
theorem rule_218f6b4eadcd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_218f6b4eadcd_2 p c fact other = .included ↔ territory domain_218f6b4eadcd_2 p c ∧
    fact domain_218f6b4eadcd_2.subject = .yes ∧ (domain_218f6b4eadcd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_218f6b4eadcd_2 p c fact other
example : check_218f6b4eadcd_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_218f6b4eadcd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_218f6b4eadcd_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文
第二条　本省行政区域内社会信用信息的归集、披露、应用及其管理活动，适用本条例。
地域和事项 · 「本省行政区域内社会信用信息的归集、披露、应用及其管理活动，适用本条例。」
-/
def domain_6b9207781be9_2 : Domain := ⟨"湖北省", "", "社会信用信息的归集、披露、应用及其管理活动", false⟩
def check_6b9207781be9_2 := route domain_6b9207781be9_2
theorem rule_6b9207781be9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b9207781be9_2 p c fact other = .included ↔ territory domain_6b9207781be9_2 p c ∧
    fact domain_6b9207781be9_2.subject = .yes ∧ (domain_6b9207781be9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b9207781be9_2 p c fact other
example : check_6b9207781be9_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6b9207781be9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b9207781be9_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文
第二条　本条例适用于本省行政区域内种质资源保护与利用、育种创新、品种管理、种子生产经营以及监督、保障等活动。
本条例所称种子，是指农作物、林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「本条例适用于本省行政区域内种质资源保护与利用、育种创新、品种管理、种子生产经营以及监督、保障等活动。」
-/
def domain_359a14a5b043_2 : Domain := ⟨"湖北省", "", "种质资源保护与利用、育种创新、品种管理、种子生产经营以及监督、保障等活动", false⟩
def check_359a14a5b043_2 := route domain_359a14a5b043_2
theorem rule_359a14a5b043_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_359a14a5b043_2 p c fact other = .included ↔ territory domain_359a14a5b043_2 p c ∧
    fact domain_359a14a5b043_2.subject = .yes ∧ (domain_359a14a5b043_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_359a14a5b043_2 p c fact other
example : check_359a14a5b043_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_359a14a5b043_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_359a14a5b043_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文
第三十条　在本省审定、认定、引种备案的农作物或者林木品种有下列情形之一的，由省农作物品种或者林木品种审定委员会审核后予以撤销，由省人民政府农业农村、林业主管部门分别予以公告：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）未按照要求提供品种标准样品或者标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定、认定、备案的；
（五）其他应当予以撤销的情形。
引种备案品种被原品种审定委员会撤销审定的，由省人民政府农业农村、林业主管部门撤销备案并公告。
列举情形之一 · 「在本省审定、认定、引种备案的农作物或者林木品种有下列情形之一的，由省农作物品种或者林木品种审定委员会审核后予以撤销，由省人民政府农业农村、林业主管部门分别予以公告：」
-/
def check_359a14a5b043_30 := review .alternative 5
theorem rule_359a14a5b043_30 (xs : List Item) :
    check_359a14a5b043_30 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_359a14a5b043_30 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_359a14a5b043_30 (List.replicate 5 .no) = .clear := by decide
example : check_359a14a5b043_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_359a14a5b043_30 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文
第三十一条　种子生产经营许可证按照国家规定实行分级审核、核发。
有下列情形之一的，生产经营者不需要办理种子生产经营许可证：
（一）只从事非主要农作物种子或者非主要林木种子生产的；
（二）农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换的；
（三）在种子生产经营许可证载明的有效区域设立分支机构的；
（四）专门经营不再分装的包装种子的；
（五）受具有种子生产经营许可证的种子生产经营者书面委托生产、代销其种子的。
前款第三项、第四项、第五项规定的情形，种子生产经营者应当向所在地县级人民政府农业农村、林业主管部门备案。
列举情形之一 · 「有下列情形之一的，生产经营者不需要办理种子生产经营许可证：」
-/
def check_359a14a5b043_31 := review .alternative 5
theorem rule_359a14a5b043_31 (xs : List Item) :
    check_359a14a5b043_31 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_359a14a5b043_31 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_359a14a5b043_31 (List.replicate 5 .no) = .clear := by decide
example : check_359a14a5b043_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_359a14a5b043_31 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文
第二条　本条例适用于本省行政区域内开展科学技术进步以及相关服务和管理等活动。
地域和事项 · 「本条例适用于本省行政区域内开展科学技术进步以及相关服务和管理等活动。」
-/
def domain_b5e8166d7f08_2 : Domain := ⟨"湖北省", "", "开展科学技术进步以及相关服务和管理等活动", false⟩
def check_b5e8166d7f08_2 := route domain_b5e8166d7f08_2
theorem rule_b5e8166d7f08_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b5e8166d7f08_2 p c fact other = .included ↔ territory domain_b5e8166d7f08_2 p c ∧
    fact domain_b5e8166d7f08_2.subject = .yes ∧ (domain_b5e8166d7f08_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b5e8166d7f08_2 p c fact other
example : check_b5e8166d7f08_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_b5e8166d7f08_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b5e8166d7f08_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文
第二条　本条例适用于本省行政区域内的红十字会工作及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的红十字会工作及其相关活动。」
-/
def domain_0bf31ff8f023_2 : Domain := ⟨"湖北省", "", "的红十字会工作及其相关活动", false⟩
def check_0bf31ff8f023_2 := route domain_0bf31ff8f023_2
theorem rule_0bf31ff8f023_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bf31ff8f023_2 p c fact other = .included ↔ territory domain_0bf31ff8f023_2 p c ∧
    fact domain_0bf31ff8f023_2.subject = .yes ∧ (domain_0bf31ff8f023_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bf31ff8f023_2 p c fact other
example : check_0bf31ff8f023_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_0bf31ff8f023_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bf31ff8f023_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文
第十一条　县级以上红十字会依法履行下列职责：
（一）开展救援、救灾相关工作，在自然灾害、事故灾难、公共卫生事件等突发事件中，参与紧急救援和灾后重建；
（二）建立红十字应急救护培训体系，建设必要设施，开展技能培训和演练，普及应急救护、防灾避险和卫生健康知识；
（三）开展红十字人道救助工作，参与扶贫、济困、扶老、救孤、恤病、助残等救助活动；
（四）参与、推动无偿献血、遗体和人体器官捐献工作，参与开展造血干细胞捐献的宣传动员、志愿者招募、资料库管理、捐献服务和表彰激励等工作，开展艾滋病预防控制宣传和教育等工作；
（五）组织开展红十字志愿服务，按照专业或者领域成立红十字志愿服务队伍，进行志愿者培训，为志愿者参与志愿服务活动提供必要条件；
（六）组织开展红十字青少年工作，根据青少年年龄特点和成长规律，开展健康教育、珍爱生命教育、应急救护培训、志愿服务、人道理念传播等红十字活动；
（七）开展群众性宣传活动，宣传红十字有关法律、法规，传播红十字知识和文化，弘扬红十字精神；
（八）兴办符合红十字会宗旨的公益事业；
（九）按照中国红十字会总会部署，参与国际人道主义救援工作；
（十）完成人民政府委托事宜，协助人民政府开展与其职责相关的其他人道主义活动。
分项义务 · 「县级以上红十字会依法履行下列职责：」
-/
def check_0bf31ff8f023_11 := review .obligation 10
theorem rule_0bf31ff8f023_11 (xs : List Item) :
    check_0bf31ff8f023_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_0bf31ff8f023_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_0bf31ff8f023_11 (List.replicate 10 .yes) = .clear := by decide
example : check_0bf31ff8f023_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_0bf31ff8f023_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文
第二条　本条例适用于本省行政区域内绿色建筑的规划、建设、运行、改造及其监督管理活动。
本条例所称绿色建筑，是指在建筑全寿命期内节约资源、保护环境、减少污染，为人们提供健康、安全、适用、高效的使用空间，最大限度地实现人与自然和谐共生的高质量民用建筑。
地域和事项 · 「本条例适用于本省行政区域内绿色建筑的规划、建设、运行、改造及其监督管理活动。」
-/
def domain_eae75f59858a_2 : Domain := ⟨"湖北省", "", "绿色建筑的规划、建设、运行、改造及其监督管理活动", false⟩
def check_eae75f59858a_2 := route domain_eae75f59858a_2
theorem rule_eae75f59858a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eae75f59858a_2 p c fact other = .included ↔ territory domain_eae75f59858a_2 p c ∧
    fact domain_eae75f59858a_2.subject = .yes ∧ (domain_eae75f59858a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eae75f59858a_2 p c fact other
example : check_eae75f59858a_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_eae75f59858a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eae75f59858a_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文
第二十六条　绿色建筑的运行维护应当符合下列要求：
（一）运行管理制度完备；
（二）屋顶、外墙、外门窗等建筑围护结构安全完好，遮阳等设施设备正常、安全运行；
（三）供暖、通风、空调、电梯、照明、给排水、供电、通信、燃气、可再生能源、消防设施、无障碍设施等设备系统正常、安全运行；
（四）节能、节水、碳排放量等指标符合国家和本省的规定；
（五）室内的温湿度、噪声、采光、空气质量等环境指标达到绿色建筑相关要求；
（六）绿地完整，植被完好；
（七）废气、污水、固体废弃物及其他有害物质排放和处置符合国家和本省的规定；
（八）国家和本省规定的其他要求。
分项义务 · 「绿色建筑的运行维护应当符合下列要求：」
-/
def check_eae75f59858a_26 := review .obligation 8
theorem rule_eae75f59858a_26 (xs : List Item) :
    check_eae75f59858a_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_eae75f59858a_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_eae75f59858a_26 (List.replicate 8 .yes) = .clear := by decide
example : check_eae75f59858a_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_eae75f59858a_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文
第二条　本条例适用于本省行政区域内老年教育及其相关活动。
本条例所称老年教育，是指以老年人为对象，为满足老年人终身学习、增进身心健康、提升生活品质、参与社会发展等需求所开展的教育活动。
本条例所称老年教育机构，是指由政府、企业事业单位、社会组织或者公民个人依法举办的从事老年教育活动的组织，包括各级各类老年大学、老年开放大学、老年学校以及其他开展老年教育活动的组织。
地域和事项 · 「本条例适用于本省行政区域内老年教育及其相关活动。」
-/
def domain_f8543bf344ec_2 : Domain := ⟨"湖北省", "", "老年教育及其相关活动", false⟩
def check_f8543bf344ec_2 := route domain_f8543bf344ec_2
theorem rule_f8543bf344ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8543bf344ec_2 p c fact other = .included ↔ territory domain_f8543bf344ec_2 p c ∧
    fact domain_f8543bf344ec_2.subject = .yes ∧ (domain_f8543bf344ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8543bf344ec_2 p c fact other
example : check_f8543bf344ec_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f8543bf344ec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8543bf344ec_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文
第二条　在本省行政区域内从事耕地质量保护及其相关活动，适用本条例。
本条例所称耕地质量，是指由耕地地力、田间基础设施、耕地土壤环境等构成的满足农作物生长适宜性、安全性和持续性的能力。
地域和事项 · 「在本省行政区域内从事耕地质量保护及其相关活动，适用本条例。」
-/
def domain_bfd734c6c040_2 : Domain := ⟨"湖北省", "", "从事耕地质量保护及其相关活动", false⟩
def check_bfd734c6c040_2 := route domain_bfd734c6c040_2
theorem rule_bfd734c6c040_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bfd734c6c040_2 p c fact other = .included ↔ territory domain_bfd734c6c040_2 p c ∧
    fact domain_bfd734c6c040_2.subject = .yes ∧ (domain_bfd734c6c040_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bfd734c6c040_2 p c fact other
example : check_bfd734c6c040_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_bfd734c6c040_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bfd734c6c040_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文
第二条　本条例适用于本省行政区域内的节约用水及其监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内的节约用水及其监督管理等活动。」
-/
def domain_bc94d2a8ca32_2 : Domain := ⟨"湖北省", "", "的节约用水及其监督管理等活动", false⟩
def check_bc94d2a8ca32_2 := route domain_bc94d2a8ca32_2
theorem rule_bc94d2a8ca32_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bc94d2a8ca32_2 p c fact other = .included ↔ territory domain_bc94d2a8ca32_2 p c ∧
    fact domain_bc94d2a8ca32_2.subject = .yes ∧ (domain_bc94d2a8ca32_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bc94d2a8ca32_2 p c fact other
example : check_bc94d2a8ca32_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_bc94d2a8ca32_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bc94d2a8ca32_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文
第二条　本条例适用于本省行政区域内英雄烈士缅怀纪念、纪念设施保护管理、事迹和精神宣传弘扬、尊严和合法权益维护以及遗属抚恤优待等事项。
地域和事项 · 「本条例适用于本省行政区域内英雄烈士缅怀纪念、纪念设施保护管理、事迹和精神宣传弘扬、尊严和合法权益维护以及遗属抚恤优待等事项。」
-/
def domain_ebb28f10c8a3_2 : Domain := ⟨"湖北省", "", "英雄烈士缅怀纪念、纪念设施保护管理、事迹和精神宣传弘扬、尊严和合法权益维护以及遗属抚恤优待等事项", false⟩
def check_ebb28f10c8a3_2 := route domain_ebb28f10c8a3_2
theorem rule_ebb28f10c8a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ebb28f10c8a3_2 p c fact other = .included ↔ territory domain_ebb28f10c8a3_2 p c ∧
    fact domain_ebb28f10c8a3_2.subject = .yes ∧ (domain_ebb28f10c8a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ebb28f10c8a3_2 p c fact other
example : check_ebb28f10c8a3_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_ebb28f10c8a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ebb28f10c8a3_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文
第十七条　英雄烈士纪念设施由县级以上人民政府退役军人工作主管部门统一管理。但有下列情形之一的，可以由现行保护单位或者管理单位继续负责保护管理：
（一）位于军事禁区、军事管理区；
（二）已有保护单位或者管理单位，且英雄烈士纪念设施产权难以或者不宜同其他设施分割，不具备统一管理条件。
前款所列英雄烈士纪念设施保护单位或者管理单位应当履行保护管理责任，建立健全责任清单，依法接受退役军人工作主管部门的业务指导和监督检查。
列举情形之一 · 「但有下列情形之一的，可以由现行保护单位或者管理单位继续负责保护管理：」
-/
def check_ebb28f10c8a3_17 := review .alternative 2
theorem rule_ebb28f10c8a3_17 (xs : List Item) :
    check_ebb28f10c8a3_17 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_ebb28f10c8a3_17 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_ebb28f10c8a3_17 (List.replicate 2 .no) = .clear := by decide
example : check_ebb28f10c8a3_17 (List.replicate 2 .unknown) = .pending := by decide
example : check_ebb28f10c8a3_17 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文
第四条　血防地区县级以上人民政府卫生（含血防，下同）主管部门负责本行政区域血防综合监督管理和指导工作，履行下列职责：
（一）拟订本地区血防工作的具体政策、措施和防治规划；
（二）组织协调各有关部门开展对血吸虫病的综合防治工作；
（三）督促指导本地区血吸虫病的综合治理和科学防治工作；
（四）监督检查本地区血吸虫病的预防、治疗、监测、控制和疫情管理；
（五）组织查螺和高危易感地带药物灭螺工作；
（六）指导血防技术，普及和宣传血防知识；
（七）其他血防综合监督管理工作。
农业（含畜牧兽医、农机、能源、水产，下同）、水利、国土资源、林业、交通、发展改革、财政、民政等其他主管部门共同配合，负责职责范围内的血防工作，并实施监督管理。
凡与血防工作有关的机关、团体、企业事业单位，应当按有关规定将承担的血防工作任务列入工作计划，密切配合，共同做好血防工作。
血防地区的中央、省属单位以及驻鄂部队，应当根据属地管理原则，按照所在地县级以上人民政府血防工作总体规划的要求，服从血防工作的统一安排和部署，同步开展防治工作。
分项义务 · 「血防地区县级以上人民政府卫生（含血防，下同）主管部门负责本行政区域血防综合监督管理和指导工作，履行下列职责：」
-/
def check_3a961b5359b9_4 := review .obligation 7
theorem rule_3a961b5359b9_4 (xs : List Item) :
    check_3a961b5359b9_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3a961b5359b9_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3a961b5359b9_4 (List.replicate 7 .yes) = .clear := by decide
example : check_3a961b5359b9_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_3a961b5359b9_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文
第二条　本条例适用于本省行政区域内行政事业性国有资产的管理与监督活动。
地域和事项 · 「本条例适用于本省行政区域内行政事业性国有资产的管理与监督活动。」
-/
def domain_c95021a4b8fc_2 : Domain := ⟨"湖北省", "", "行政事业性国有资产的管理与监督活动", false⟩
def check_c95021a4b8fc_2 := route domain_c95021a4b8fc_2
theorem rule_c95021a4b8fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c95021a4b8fc_2 p c fact other = .included ↔ territory domain_c95021a4b8fc_2 p c ∧
    fact domain_c95021a4b8fc_2.subject = .yes ∧ (domain_c95021a4b8fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c95021a4b8fc_2 p c fact other
example : check_c95021a4b8fc_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_c95021a4b8fc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c95021a4b8fc_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文
第三十条　有下列情形之一的，各部门及其所属单位应当对国有资产进行清查：
（一）根据上级及本级人民政府部署要求；
（二）发生重大资产调拨、划转以及单位分立、合并、改制、撤销、隶属关系改变等情形；
（三）因自然灾害等不可抗力造成资产毁损、灭失；
（四）会计信息严重失真；
（五）国有资产出现重大流失；
（六）国家统一的会计制度发生重大变更，涉及资产核算方法发生重要变化；
（七）其他应当进行资产清查的情形。
资产清查工作内容主要包括单位基本情况清理、账务清理、财产清查和完善制度等。
列举情形之一 · 「有下列情形之一的，各部门及其所属单位应当对国有资产进行清查：」
-/
def check_c95021a4b8fc_30 := review .alternative 7
theorem rule_c95021a4b8fc_30 (xs : List Item) :
    check_c95021a4b8fc_30 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_c95021a4b8fc_30 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_c95021a4b8fc_30 (List.replicate 7 .no) = .clear := by decide
example : check_c95021a4b8fc_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_c95021a4b8fc_30 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文
第三十二条　行政执法机关及其行政执法人员不得实施下列行为：
（一）超越职权或者滥用职权；
（二）违反法定程序；
（三）违法委托行政执法；
（四）野蛮、粗暴执法；
（五）利用职权谋取不当利益或者保护本地区、本部门不当利益；
（六）泄露国家秘密、商业秘密或者侵犯个人隐私；
（七）其他违法行为。
分项禁止 · 「行政执法机关及其行政执法人员不得实施下列行为：」
-/
def check_5c25e84629db_32 := review .prohibition 7
theorem rule_5c25e84629db_32 (xs : List Item) :
    check_5c25e84629db_32 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5c25e84629db_32 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5c25e84629db_32 (List.replicate 7 .no) = .clear := by decide
example : check_5c25e84629db_32 (List.replicate 7 .unknown) = .pending := by decide
example : check_5c25e84629db_32 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文
第二条　本条例适用于本省行政区域内产品质量、工程质量和服务质量的促进活动。
地域和事项 · 「本条例适用于本省行政区域内产品质量、工程质量和服务质量的促进活动。」
-/
def domain_6d187b069b10_2 : Domain := ⟨"湖北省", "", "产品质量、工程质量和服务质量的促进活动", false⟩
def check_6d187b069b10_2 := route domain_6d187b069b10_2
theorem rule_6d187b069b10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d187b069b10_2 p c fact other = .included ↔ territory domain_6d187b069b10_2 p c ∧
    fact domain_6d187b069b10_2.subject = .yes ∧ (domain_6d187b069b10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d187b069b10_2 p c fact other
example : check_6d187b069b10_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6d187b069b10_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d187b069b10_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第十三条　申请从事出租汽车客运经营的，应当具备下列条件：
（一）有与其经营业务相适应并经检测合格的车辆；
（二）有依法取得相应的机动车驾驶证和从业资格证的驾驶人员；
（三）有健全的安全生产等管理制度；
（四）法律、法规规定的其他条件。
出租汽车客运经营许可期限为4年至8年，同一城市实行统一的经营许可期限。
分项义务 · 「申请从事出租汽车客运经营的，应当具备下列条件：」
-/
def check_6c94a8a8a5c2_13 := review .obligation 4
theorem rule_6c94a8a8a5c2_13 (xs : List Item) :
    check_6c94a8a8a5c2_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6c94a8a8a5c2_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6c94a8a8a5c2_13 (List.replicate 4 .yes) = .clear := by decide
example : check_6c94a8a8a5c2_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_6c94a8a8a5c2_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文
第二十七条　从事机动车综合性能检测经营的，应当具备下列条件：
（一）有与其经营类别及项目相适应的场地；
（二）有必要的设备、设施和技术人员；
（三）有健全的机动车综合性能检测管理制度；
（四）有必要的环境保护措施；
（五）经省级市场监督管理部门或者其授权的机构计量认证考核合格。
机动车综合性能检测实行社会化，任何国家机关以及车辆管理部门不得经营或者参与经营机动车综合性能检测业务。
分项义务 · 「从事机动车综合性能检测经营的，应当具备下列条件：」
-/
def check_6c94a8a8a5c2_27 := review .obligation 5
theorem rule_6c94a8a8a5c2_27 (xs : List Item) :
    check_6c94a8a8a5c2_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6c94a8a8a5c2_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6c94a8a8a5c2_27 (List.replicate 5 .yes) = .clear := by decide
example : check_6c94a8a8a5c2_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_6c94a8a8a5c2_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第二条　本省行政区域内邮政业规划、建设、服务和监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内邮政业规划、建设、服务和监督管理活动，适用本条例。」
-/
def domain_2c9507505cfe_2 : Domain := ⟨"湖北省", "", "邮政业规划、建设、服务和监督管理活动", false⟩
def check_2c9507505cfe_2 := route domain_2c9507505cfe_2
theorem rule_2c9507505cfe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c9507505cfe_2 p c fact other = .included ↔ territory domain_2c9507505cfe_2 p c ∧
    fact domain_2c9507505cfe_2.subject = .yes ∧ (domain_2c9507505cfe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c9507505cfe_2 p c fact other
example : check_2c9507505cfe_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2c9507505cfe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c9507505cfe_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文
第二十二条　邮政企业及其工作人员不得实施下列行为：
（一）私拆、隐匿、毁弃、盗窃邮件；
（二）无故积压邮件、汇款；
（三）撕揭邮票；
（四）无故拒绝、拖延、中断应当为用户办理的邮政服务；
（五）擅自变更邮政普遍服务和特殊服务收费标准或者增加收费项目；
（六）强迫、误导或者限定用户使用指定的业务，向用户搭售商品、服务或者附加其他不合理条件；
（七）野蛮分拣，以抛扔、踩踏或者其他危险方法处理邮件；
（八）法律、法规禁止的其他行为。
分项禁止 · 「邮政企业及其工作人员不得实施下列行为：」
-/
def check_2c9507505cfe_22 := review .prohibition 8
theorem rule_2c9507505cfe_22 (xs : List Item) :
    check_2c9507505cfe_22 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_2c9507505cfe_22 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_2c9507505cfe_22 (List.replicate 8 .no) = .clear := by decide
example : check_2c9507505cfe_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_2c9507505cfe_22 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文
第二条　本条例适用于本省行政区域内铁路安全管理及其有关活动。
地域和事项 · 「本条例适用于本省行政区域内铁路安全管理及其有关活动。」
-/
def domain_de1fa597a792_2 : Domain := ⟨"湖北省", "", "铁路安全管理及其有关活动", false⟩
def check_de1fa597a792_2 := route domain_de1fa597a792_2
theorem rule_de1fa597a792_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de1fa597a792_2 p c fact other = .included ↔ territory domain_de1fa597a792_2 p c ∧
    fact domain_de1fa597a792_2.subject = .yes ∧ (domain_de1fa597a792_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_de1fa597a792_2 p c fact other
example : check_de1fa597a792_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_de1fa597a792_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de1fa597a792_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文
第五条　铁路沿线县级以上人民政府主要履行下列职责：（一）将铁路安全工作纳入安全生产、平安建设考核；（二）建立铁路沿线安全管理综合协调机制；（三）制定铁路安全管理有关部门的职责清单；（四）落实铁路护路联防安全稳定工作责任制；（五）将铁路安全管理有关工作经费纳入财政预算，并建立动态调整机制。铁路沿线县级以上人民政府有关部门应当按照各自职责，依法做好铁路安全管理工作。铁路沿线乡镇人民政府、街道办事处依法协助做好保障铁路安全的有关工作。铁路沿线各级人民政府和铁路运输企业应当建立铁路沿线安全环境管理双段长责任制，共同履行铁路沿线安全隐患治理责任。
分项义务 · 「铁路沿线县级以上人民政府主要履行下列职责：」
-/
def check_de1fa597a792_5 := review .obligation 5
theorem rule_de1fa597a792_5 (xs : List Item) :
    check_de1fa597a792_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_de1fa597a792_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_de1fa597a792_5 (List.replicate 5 .yes) = .clear := by decide
example : check_de1fa597a792_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_de1fa597a792_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文
第二条　本省行政区域内的防震减灾活动，适用本条例。
地域和事项 · 「本省行政区域内的防震减灾活动，适用本条例。」
-/
def domain_2a344d7569b3_2 : Domain := ⟨"湖北省", "", "的防震减灾活动", false⟩
def check_2a344d7569b3_2 := route domain_2a344d7569b3_2
theorem rule_2a344d7569b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a344d7569b3_2 p c fact other = .included ↔ territory domain_2a344d7569b3_2 p c ∧
    fact domain_2a344d7569b3_2.subject = .yes ∧ (domain_2a344d7569b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a344d7569b3_2 p c fact other
example : check_2a344d7569b3_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_2a344d7569b3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a344d7569b3_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文
第二条　本省行政区域内的企业、事业单位、社会组织（以下统称用人单位）和与其建立劳动关系的职工，开展集体协商和订立、履行、变更、解除或者终止集体合同，适用本条例。
地域和事项 · 「本省行政区域内的企业、事业单位、社会组织（以下统称用人单位）和与其建立劳动关系的职工，开展集体协商和订立、履行、变更、解除或者终止集体合同，适用本条例。」
-/
def domain_a22c73038ed0_2 : Domain := ⟨"湖北省", "", "的企业、事业单位、社会组织（以下统称用人单位）和与其建立劳动关系的职工，开展集体协商和订立、履行、变更、解除或者终止集体合同", false⟩
def check_a22c73038ed0_2 := route domain_a22c73038ed0_2
theorem rule_a22c73038ed0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a22c73038ed0_2 p c fact other = .included ↔ territory domain_a22c73038ed0_2 p c ∧
    fact domain_a22c73038ed0_2.subject = .yes ∧ (domain_a22c73038ed0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a22c73038ed0_2 p c fact other
example : check_a22c73038ed0_2 "湖北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a22c73038ed0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a22c73038ed0_2 "湖北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
