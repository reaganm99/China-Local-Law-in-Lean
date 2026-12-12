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

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文
第九条　县（市、区）人民政府、市人民政府工作部门以及其他承担公共管理服务职能的企业、事业单位是热线事项承办单位（以下简称承办单位）。
承办单位应当明确12345热线工作机构（岗位）和工作人员，并履行下列职责：
（一）办理市12345热线工作机构转办的热线事项，指导和监督所属部门、单位做好有关热线工作；
（二）负责12345热线知识库信息的更新；
（三）负责12345热线工作人员的培训与管理；
（四）完成市12345热线工作机构交办的其他相关事项。
承办单位主要负责人对热线事项办理工作全面负责。
分项义务 · 「承办单位应当明确12345热线工作机构（岗位）和工作人员，并履行下列职责：」
-/
def check_fd39b590c43e_9 := review .obligation 4
theorem rule_fd39b590c43e_9 (xs : List Item) :
    check_fd39b590c43e_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fd39b590c43e_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fd39b590c43e_9 (List.replicate 4 .yes) = .clear := by decide
example : check_fd39b590c43e_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_fd39b590c43e_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文
第十九条　热线事项有下列情形之一的，不予受理：
（一）依法应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的；
（二）已经进入信访程序的；
（三）涉及国家秘密、商业秘密、个人隐私和违反社会公序良俗的；
（四）承办单位已依法作出处理，且有合法、合理结论的；
（五）其他依法不予受理的情形。
不予受理的热线事项，12345热线受理人员应当说明理由；符合前款第一项所列情形的，应当同时告知服务对象相关办理途径。
列举情形之一 · 「热线事项有下列情形之一的，不予受理：」
-/
def check_fd39b590c43e_19 := review .alternative 5
theorem rule_fd39b590c43e_19 (xs : List Item) :
    check_fd39b590c43e_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_fd39b590c43e_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_fd39b590c43e_19 (List.replicate 5 .no) = .clear := by decide
example : check_fd39b590c43e_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_fd39b590c43e_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文
第二条　本市行政区域内会展业的促进与扶持，会展活动的服务与管理，适用本条例。
地域和事项 · 「本市行政区域内会展业的促进与扶持，会展活动的服务与管理，适用本条例。」
-/
def domain_f2fc287c1390_2 : Domain := ⟨"山东省", "潍坊市", "会展业的促进与扶持，会展活动的服务与管理", false⟩
def check_f2fc287c1390_2 := route domain_f2fc287c1390_2
theorem rule_f2fc287c1390_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f2fc287c1390_2 p c fact other = .included ↔ territory domain_f2fc287c1390_2 p c ∧
    fact domain_f2fc287c1390_2.subject = .yes ∧ (domain_f2fc287c1390_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f2fc287c1390_2 p c fact other
example : check_f2fc287c1390_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_f2fc287c1390_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f2fc287c1390_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文
第二条　本市行政区域内的供热规划、建设、经营、使用及相关管理活动，适用本条例。
本条例所称供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为。
地域和事项 · 「本市行政区域内的供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_b895a1a5951d_2 : Domain := ⟨"山东省", "潍坊市", "的供热规划、建设、经营、使用及相关管理活动", false⟩
def check_b895a1a5951d_2 := route domain_b895a1a5951d_2
theorem rule_b895a1a5951d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b895a1a5951d_2 p c fact other = .included ↔ territory domain_b895a1a5951d_2 p c ∧
    fact domain_b895a1a5951d_2.subject = .yes ∧ (domain_b895a1a5951d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b895a1a5951d_2 p c fact other
example : check_b895a1a5951d_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_b895a1a5951d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b895a1a5951d_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第二条　本市行政区域内历史文化名城保护、利用和管理相关活动，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城保护、利用和管理相关活动，适用本条例。」
-/
def domain_25ca18dd5896_2 : Domain := ⟨"山东省", "潍坊市", "历史文化名城保护、利用和管理相关活动", false⟩
def check_25ca18dd5896_2 := route domain_25ca18dd5896_2
theorem rule_25ca18dd5896_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_25ca18dd5896_2 p c fact other = .included ↔ territory domain_25ca18dd5896_2 p c ∧
    fact domain_25ca18dd5896_2.subject = .yes ∧ (domain_25ca18dd5896_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_25ca18dd5896_2 p c fact other
example : check_25ca18dd5896_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_25ca18dd5896_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_25ca18dd5896_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文
第十三条　市、县（市、区）人民政府自然资源和规划主管部门应当会同同级住房和城乡建设、文物主管部门，编制历史建筑保护图则，用于指导历史建筑保护工作。历史建筑保护图则应当包括下列内容：
（一）名称、位置和建设年代；
（二）核心价值要素；
（三）保护类别、保护要求和利用建议；
（四）保护范围、建设活动控制要求和禁止使用功能；
（五）法律法规规定的其他内容。
市、县（市、区）人民政府自然资源和规划主管部门应当将历史建筑保护图则及其使用说明书，免费向所有权人、使用人、管理人和物业服务单位提供。
分项义务 · 「历史建筑保护图则应当包括下列内容：」
-/
def check_25ca18dd5896_13 := review .obligation 5
theorem rule_25ca18dd5896_13 (xs : List Item) :
    check_25ca18dd5896_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_25ca18dd5896_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_25ca18dd5896_13 (List.replicate 5 .yes) = .clear := by decide
example : check_25ca18dd5896_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_25ca18dd5896_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文
第十条　古树后备资源有下列情形之一的，可以依法砍伐：
（一）已经死亡的；
（二）发生检疫性病虫害或者发生其他严重病虫害，无保留价值的；
（三）因抢险救灾或者处理突发事件确实需要的；
（四）妨碍公众生命财产安全和公共设施、不可移动文物保护单位安全，且采取防护措施仍无法消除危险的；
（五）因公共管理需要，确需更新改造的；
（六）因项目建设或者其他原因无法避让的。
符合前款第四项至第六项规定情形的古树后备资源，具有移植价值的，应当优先移植。
列举情形之一 · 「古树后备资源有下列情形之一的，可以依法砍伐：」
-/
def check_a93356ec1a65_10 := review .alternative 6
theorem rule_a93356ec1a65_10 (xs : List Item) :
    check_a93356ec1a65_10 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_a93356ec1a65_10 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_a93356ec1a65_10 (List.replicate 6 .no) = .clear := by decide
example : check_a93356ec1a65_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_a93356ec1a65_10 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_141d49870ee7_2 : Domain := ⟨"山东省", "潍坊市", "大气污染防治及其监督管理活动", false⟩
def check_141d49870ee7_2 := route domain_141d49870ee7_2
theorem rule_141d49870ee7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_141d49870ee7_2 p c fact other = .included ↔ territory domain_141d49870ee7_2 p c ∧
    fact domain_141d49870ee7_2.subject = .yes ∧ (domain_141d49870ee7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_141d49870ee7_2 p c fact other
example : check_141d49870ee7_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_141d49870ee7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_141d49870ee7_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文
第六条　推行排污协议制度。有下列情形之一的，生态环境主管部门可以与排污单位签订排污协议，明确污染物排放要求以及相应的权利和义务：
（一）根据本市环境治理要求，对排污单位提出严于国家、省有关标准，以及排污许可证规定的排放要求的；
（二）排污单位根据自身技术改进可能和污染防治水平，主动提出削减排放要求的；
（三）排污单位申请排放国家和省尚未制定排放标准的污染物的。
排污单位与生态环境主管部门签订排污协议，并实现约定的污染物减排目标的，生态环境主管部门应当给予奖励和支持。违反协议约定的，应当按照协议承担责任。
列举情形之一 · 「有下列情形之一的，生态环境主管部门可以与排污单位签订排污协议，明确污染物排放要求以及相应的权利和义务：」
-/
def check_141d49870ee7_6 := review .alternative 3
theorem rule_141d49870ee7_6 (xs : List Item) :
    check_141d49870ee7_6 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_141d49870ee7_6 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_141d49870ee7_6 (List.replicate 3 .no) = .clear := by decide
example : check_141d49870ee7_6 (List.replicate 3 .unknown) = .pending := by decide
example : check_141d49870ee7_6 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文
第二条　本市行政区域内居家和社区养老服务及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内居家和社区养老服务及其监督管理活动，适用本条例。」
-/
def domain_00a3dc253861_2 : Domain := ⟨"山东省", "潍坊市", "居家和社区养老服务及其监督管理活动", false⟩
def check_00a3dc253861_2 := route domain_00a3dc253861_2
theorem rule_00a3dc253861_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_00a3dc253861_2 p c fact other = .included ↔ territory domain_00a3dc253861_2 p c ∧
    fact domain_00a3dc253861_2.subject = .yes ∧ (domain_00a3dc253861_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_00a3dc253861_2 p c fact other
example : check_00a3dc253861_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_00a3dc253861_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_00a3dc253861_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文
第二条　本市行政区域内从事快递经营活动、接受快递服务以及对快递业实施监督管理，适用本条例。
本条例所称快递经营活动，是指依法取得快递业务经营许可的企业，在承诺的期限内快速完成物品收寄、分拣、运输、投递等环节的寄递活动。
地域和事项 · 「本市行政区域内从事快递经营活动、接受快递服务以及对快递业实施监督管理，适用本条例。」
-/
def domain_3b5399f23622_2 : Domain := ⟨"山东省", "潍坊市", "从事快递经营活动、接受快递服务以及对快递业实施监督管理", false⟩
def check_3b5399f23622_2 := route domain_3b5399f23622_2
theorem rule_3b5399f23622_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3b5399f23622_2 p c fact other = .included ↔ territory domain_3b5399f23622_2 p c ∧
    fact domain_3b5399f23622_2.subject = .yes ∧ (domain_3b5399f23622_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3b5399f23622_2 p c fact other
example : check_3b5399f23622_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_3b5399f23622_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3b5399f23622_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，遵守宪法和法律法规，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_13f2540452ed_2 : Domain := ⟨"山东省", "潍坊市", "的文明行为促进工作", false⟩
def check_13f2540452ed_2 := route domain_13f2540452ed_2
theorem rule_13f2540452ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13f2540452ed_2 p c fact other = .included ↔ territory domain_13f2540452ed_2 p c ∧
    fact domain_13f2540452ed_2.subject = .yes ∧ (domain_13f2540452ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13f2540452ed_2 p c fact other
example : check_13f2540452ed_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_13f2540452ed_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13f2540452ed_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十二条　在维护公共卫生环境方面，应当遵守下列文明行为规范：
（一）维护公共场所干净、整洁；
（二）爱护和合理使用环境卫生设施；
（三）保持公共厕所卫生，文明如厕；
（四）文明、安全、绿色祭祀，不在公共场所抛撒、焚烧祭奠物品；
（五）疫情期间或者患有传染性疾病时，采取佩戴口罩等有效措施防止疾病传播，如实提供有关情况，主动配合检验、隔离、治疗等；
（六）文明饲养宠物；
（七）其他维护公共卫生环境的文明行为规范。
分项义务 · 「在维护公共卫生环境方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_12 := review .obligation 7
theorem rule_13f2540452ed_12 (xs : List Item) :
    check_13f2540452ed_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_13f2540452ed_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_13f2540452ed_12 (List.replicate 7 .yes) = .clear := by decide
example : check_13f2540452ed_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_13f2540452ed_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十四条　在维护社区和谐方面，应当遵守下列文明行为规范：
（一）邻里和睦、友爱互助，积极参与社区组织的公益活动，遵守社区居民公约、管理规约；
（二）维护公共区域整洁、有序，爱护公共设施；
（三）控制活动噪声，避免干扰他人正常生活；
（四）规范有序停放车辆，在指定位置充电；
（五）其他维护社区和谐的文明行为规范。
分项义务 · 「在维护社区和谐方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_14 := review .obligation 5
theorem rule_13f2540452ed_14 (xs : List Item) :
    check_13f2540452ed_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13f2540452ed_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13f2540452ed_14 (List.replicate 5 .yes) = .clear := by decide
example : check_13f2540452ed_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_13f2540452ed_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十五条　在维护乡村文明方面，应当遵守下列文明行为规范：
（一）遵守村规民约，邻里和谐互助，共建平安乡村；
（二）崇尚勤劳致富，抵制好逸恶劳；
（三）建设美丽庭院，保持房前屋后干净整洁，及时清理家禽家畜粪便，做好污水处理；
（四）传承乡村文脉，维护乡村良俗，抵制恶俗婚闹、人情攀比、大操大办等；
（五）其他维护乡村文明的行为规范。
分项义务 · 「在维护乡村文明方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_15 := review .obligation 5
theorem rule_13f2540452ed_15 (xs : List Item) :
    check_13f2540452ed_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13f2540452ed_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13f2540452ed_15 (List.replicate 5 .yes) = .clear := by decide
example : check_13f2540452ed_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_13f2540452ed_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十六条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯、宗教信仰；
（二）遵守景区景点秩序，服从管理；
（三）爱护英雄烈士纪念设施、文物古迹；
（四）爱护景区景点公共设施、花草树木，维护景区环境；
（五）其他文明旅游的行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_16 := review .obligation 5
theorem rule_13f2540452ed_16 (xs : List Item) :
    check_13f2540452ed_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13f2540452ed_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13f2540452ed_16 (List.replicate 5 .yes) = .clear := by decide
example : check_13f2540452ed_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_13f2540452ed_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十七条　在文明观赏方面，应当遵守下列文明行为规范：
（一）在文化体育场馆遵守观赏礼仪，服从现场管理；
（二）观看体育比赛、文艺演出时尊重运动员、教练员、裁判员、演职人员和其他观众，文明喝彩助威；
（三）爱护场馆设施、展品，遵守关于拍照、录音、录像的规定；
（四）其他文明观赏的行为规范。
分项义务 · 「在文明观赏方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_17 := review .obligation 4
theorem rule_13f2540452ed_17 (xs : List Item) :
    check_13f2540452ed_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13f2540452ed_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13f2540452ed_17 (List.replicate 4 .yes) = .clear := by decide
example : check_13f2540452ed_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_13f2540452ed_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十八条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）文明互动，理性表达；
（二）尊重他人权利，拒绝网络暴力，不信谣、不传谣、不造谣；
（三）传播先进文化，抵制恐怖、暴力、色情、低俗、虚假等不良信息；
（四）防范、抵制电信网络诈骗行为，协助配合有关部门开展反电信网络诈骗活动；
（五）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_18 := review .obligation 5
theorem rule_13f2540452ed_18 (xs : List Item) :
    check_13f2540452ed_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_13f2540452ed_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_13f2540452ed_18 (List.replicate 5 .yes) = .clear := by decide
example : check_13f2540452ed_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_13f2540452ed_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第十九条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）规范医疗服务行为，尊重患者，用语文明，对患者的隐私和个人信息保密，维护患者合法权益；
（二）尊重医务人员和医学规律，理性处理医疗争议，依法表达合理诉求，不采用过激言行妨碍医务人员正常工作；
（三）遵守医疗秩序，保持诊疗场所的整洁和安静，听从工作人员指引，配合开展诊疗活动，不随意丢弃医疗废物；
（四）其他维护医疗秩序的文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_19 := review .obligation 4
theorem rule_13f2540452ed_19 (xs : List Item) :
    check_13f2540452ed_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13f2540452ed_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13f2540452ed_19 (List.replicate 4 .yes) = .clear := by decide
example : check_13f2540452ed_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_13f2540452ed_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第二十条　在文明用餐、防止餐饮浪费方面，应当遵守下列文明行为规范：
（一）推行分餐制，使用公筷公勺；
（二）个人用餐自觉践行“光盘行动”；
（三）餐饮服务经营者应当在显著位置张贴或者摆放节约食物、杜绝浪费的标识，提醒消费者适量点餐、取餐，剩餐打包；
（四）讲究餐桌礼仪，文明饮酒；
（五）集中供餐单位应当建立健全制止餐饮浪费工作机制，优化供餐方式，做到按用餐人数采购、配餐，制止浪费行为；
（六）餐饮行业协会加强行业自律，建立健全行业规范，引导餐饮经营者自觉开展反食品浪费活动；
（七）其他文明用餐、防止餐饮浪费的行为规范。
分项义务 · 「在文明用餐、防止餐饮浪费方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_20 := review .obligation 7
theorem rule_13f2540452ed_20 (xs : List Item) :
    check_13f2540452ed_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_13f2540452ed_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_13f2540452ed_20 (List.replicate 7 .yes) = .clear := by decide
example : check_13f2540452ed_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_13f2540452ed_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第二十一条　在文明健康生活方式方面，应当遵守下列文明行为规范：
（一）积极参与生态文明建设活动；
（二）绿色低碳生活，优先选择步行、骑行或者乘坐公共交通工具出行；
（三）节约水、电、气等资源；
（四）文明节俭操办婚丧嫁娶等活动；
（五）积极参与全民健身活动；
（六）抵制黄赌毒、封建迷信、邪教等活动；
（七）其他有关文明健康生活方式的行为规范。
分项义务 · 「在文明健康生活方式方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_21 := review .obligation 7
theorem rule_13f2540452ed_21 (xs : List Item) :
    check_13f2540452ed_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_13f2540452ed_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_13f2540452ed_21 (List.replicate 7 .yes) = .clear := by decide
example : check_13f2540452ed_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_13f2540452ed_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文
第二十二条　在生活垃圾处理方面，应当遵守下列文明行为规范：
（一）自觉进行垃圾分类、分装，分类投放；
（二）在公共场所活动离开时，随身带走垃圾；
（三）参与生活垃圾减量，减少垃圾产生；
（四）其他有关生活垃圾处理的文明行为规范。
分项义务 · 「在生活垃圾处理方面，应当遵守下列文明行为规范：」
-/
def check_13f2540452ed_22 := review .obligation 4
theorem rule_13f2540452ed_22 (xs : List Item) :
    check_13f2540452ed_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_13f2540452ed_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_13f2540452ed_22 (List.replicate 4 .yes) = .clear := by decide
example : check_13f2540452ed_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_13f2540452ed_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文
第二条　本市行政区域内文物保护及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内文物保护及其相关活动，适用本条例。」
-/
def domain_5ff8c5397f83_2 : Domain := ⟨"山东省", "潍坊市", "文物保护及其相关活动", false⟩
def check_5ff8c5397f83_2 := route domain_5ff8c5397f83_2
theorem rule_5ff8c5397f83_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ff8c5397f83_2 p c fact other = .included ↔ territory domain_5ff8c5397f83_2 p c ∧
    fact domain_5ff8c5397f83_2.subject = .yes ∧ (domain_5ff8c5397f83_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ff8c5397f83_2 p c fact other
example : check_5ff8c5397f83_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_5ff8c5397f83_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ff8c5397f83_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文
第二条　本市行政区域内海岸带的保护、利用与管理，适用本条例。
地域和事项 · 「本市行政区域内海岸带的保护、利用与管理，适用本条例。」
-/
def domain_52b38420a9d9_2 : Domain := ⟨"山东省", "潍坊市", "海岸带的保护、利用与管理", false⟩
def check_52b38420a9d9_2 := route domain_52b38420a9d9_2
theorem rule_52b38420a9d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_52b38420a9d9_2 p c fact other = .included ↔ territory domain_52b38420a9d9_2 p c ∧
    fact domain_52b38420a9d9_2.subject = .yes ∧ (domain_52b38420a9d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_52b38420a9d9_2 p c fact other
example : check_52b38420a9d9_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_52b38420a9d9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_52b38420a9d9_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文
第二条　本市行政区域内海绵城市的规划建设、运行维护、监督管理等活动，适用本条例。
本条例所称海绵城市，是指在城市规划建设管理过程中，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划建设、运行维护、监督管理等活动，适用本条例。」
-/
def domain_4d56495935c9_2 : Domain := ⟨"山东省", "潍坊市", "海绵城市的规划建设、运行维护、监督管理等活动", false⟩
def check_4d56495935c9_2 := route domain_4d56495935c9_2
theorem rule_4d56495935c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4d56495935c9_2 p c fact other = .included ↔ territory domain_4d56495935c9_2 p c ∧
    fact domain_4d56495935c9_2.subject = .yes ∧ (domain_4d56495935c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4d56495935c9_2 p c fact other
example : check_4d56495935c9_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_4d56495935c9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4d56495935c9_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文
第二条　本市行政区域内的火灾预防、火灾扑救和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的火灾预防、火灾扑救和相关应急救援工作，适用本条例。」
-/
def domain_7e65bc0b89c6_2 : Domain := ⟨"山东省", "潍坊市", "的火灾预防、火灾扑救和相关应急救援工作", false⟩
def check_7e65bc0b89c6_2 := route domain_7e65bc0b89c6_2
theorem rule_7e65bc0b89c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7e65bc0b89c6_2 p c fact other = .included ↔ territory domain_7e65bc0b89c6_2 p c ∧
    fact domain_7e65bc0b89c6_2.subject = .yes ∧ (domain_7e65bc0b89c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7e65bc0b89c6_2 p c fact other
example : check_7e65bc0b89c6_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_7e65bc0b89c6_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7e65bc0b89c6_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文
第二条　本市行政区域内燃放烟花爆竹及其监督管理活动，适用本条例。
本条例所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。
地域和事项 · 「本市行政区域内燃放烟花爆竹及其监督管理活动，适用本条例。」
-/
def domain_ae4d5ca44e71_2 : Domain := ⟨"山东省", "潍坊市", "燃放烟花爆竹及其监督管理活动", false⟩
def check_ae4d5ca44e71_2 := route domain_ae4d5ca44e71_2
theorem rule_ae4d5ca44e71_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ae4d5ca44e71_2 p c fact other = .included ↔ territory domain_ae4d5ca44e71_2 p c ∧
    fact domain_ae4d5ca44e71_2.subject = .yes ∧ (domain_ae4d5ca44e71_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ae4d5ca44e71_2 p c fact other
example : check_ae4d5ca44e71_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_ae4d5ca44e71_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ae4d5ca44e71_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第二条　本市行政区域内的物业管理及相关监督管理活动，适用本条例。
本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理等方式，对物业服务区域内的建筑物以及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内环境卫生和秩序的活动。
物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本市行政区域内的物业管理及相关监督管理活动，适用本条例。」
-/
def domain_979647aa11db_2 : Domain := ⟨"山东省", "潍坊市", "的物业管理及相关监督管理活动", false⟩
def check_979647aa11db_2 := route domain_979647aa11db_2
theorem rule_979647aa11db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_979647aa11db_2 p c fact other = .included ↔ territory domain_979647aa11db_2 p c ∧
    fact domain_979647aa11db_2.subject = .yes ∧ (domain_979647aa11db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_979647aa11db_2 p c fact other
example : check_979647aa11db_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_979647aa11db_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_979647aa11db_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第六条　街道办事处、镇人民政府统筹、协调、监督本辖区内物业管理活动，履行下列职责：
（一）组织、指导业主大会成立、业主委员会选举换届和物业管理委员会组建工作；
（二）指导、监督业主大会、业主委员会依法履行职责；
（三）监督物业项目交接；
（四）组织开展物业服务满意度测评和服务质量评价；
（五）召集物业管理联席会议，调解处理物业纠纷；
（六）与物业管理相关的其他职责。
街道办事处、镇人民政府应当明确相应机构承担物业管理工作。
分项义务 · 「街道办事处、镇人民政府统筹、协调、监督本辖区内物业管理活动，履行下列职责：」
-/
def check_979647aa11db_6 := review .obligation 6
theorem rule_979647aa11db_6 (xs : List Item) :
    check_979647aa11db_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_979647aa11db_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_979647aa11db_6 (List.replicate 6 .yes) = .clear := by decide
example : check_979647aa11db_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_979647aa11db_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第十四条　新开发建设工程项目，建设单位应当按照规划要求配置物业服务用房，满足物业管理需求。物业服务用房的配置应当符合下列规定：
（一）独立且相对集中，方便服务业主；
（二）属于地面以上成套装修房屋，具备水、电、暖、采光、通风等正常使用功能，预留通信、网络、安保预警等端口；
（三）建筑面积按照不少于建设工程项目总建筑面积的千分之三配置，且不得少于一百平方米；
（四）与建设工程项目同步设计、同步施工、同步交付使用；建设工程项目分期开发建设的，建设单位应当在先期开发的区域按照不少于先期开发项目总建筑面积千分之三的比例配置临时物业服务用房。
物业服务用房由建设单位无偿提供，属于全体业主共有。
分项义务 · 「物业服务用房的配置应当符合下列规定：」
-/
def check_979647aa11db_14 := review .obligation 4
theorem rule_979647aa11db_14 (xs : List Item) :
    check_979647aa11db_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_979647aa11db_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_979647aa11db_14 (List.replicate 4 .yes) = .clear := by decide
example : check_979647aa11db_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_979647aa11db_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第二十九条　业主应当履行下列义务：
（一）遵守临时管理规约、管理规约和业主大会议事规则；
（二）遵守物业服务区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的制度；
（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；
（四）配合物业服务人实施物业管理；
（五）按照国家和省有关规定交纳专项维修资金；
（六）按时足额支付物业费；
（七）履行物业安全使用责任；
（八）按照有关规定分类投放生活垃圾；
（九）法律法规规定的其他义务。
业主对建筑物专有部分以外的共有部分，享有权利，履行义务；不得以放弃权利为由不履行义务。
物业使用人根据法律法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，享有相应权利，履行相应义务。
分项义务 · 「业主应当履行下列义务：」
-/
def check_979647aa11db_29 := review .obligation 9
theorem rule_979647aa11db_29 (xs : List Item) :
    check_979647aa11db_29 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_979647aa11db_29 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_979647aa11db_29 (List.replicate 9 .yes) = .clear := by decide
example : check_979647aa11db_29 (List.replicate 9 .unknown) = .pending := by decide
example : check_979647aa11db_29 (List.replicate 8 .no) = .wrongCount := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第三十三条　业主委员会是业主大会的执行机构，依照有关法律法规规定和业主大会的授权开展活动，接受业主大会和业主的监督，履行下列职责：
（一）召集并主持业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）执行业主大会的决议、决定；
（四）拟订需要提交业主大会决定事项的方案；
（五）监督专项维修资金的使用以及组织专项维修资金的补建、再次筹集；
（六）及时了解业主、物业使用人的意见和建议，督促业主按时足额支付物业费，监督和协助物业服务人履行物业服务合同；
（七）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行劝阻、制止；
（八）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（九）定期向业主通报工作情况，每半年向业主公布业主共有部分经营与收益、维修资金使用、经费开支等信息，保障业主的知情权和监督权；
（十）协调解决因物业使用、维护和管理产生的纠纷；
（十一）配合、支持居民委员会依法履行职责，并接受其指导和监督；
（十二）业主大会赋予的其他职责。
业主委员会不得决定本条例第三十一条第二款规定事项；业主大会不得授权业主委员会决定本条例第三十一条第二款规定事项，国家和省另有规定的除外。
分项义务 · 「业主委员会是业主大会的执行机构，依照有关法律法规规定和业主大会的授权开展活动，接受业主大会和业主的监督，履行下列职责：」
-/
def check_979647aa11db_33 := review .obligation 12
theorem rule_979647aa11db_33 (xs : List Item) :
    check_979647aa11db_33 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_979647aa11db_33 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_979647aa11db_33 (List.replicate 12 .yes) = .clear := by decide
example : check_979647aa11db_33 (List.replicate 12 .unknown) = .pending := by decide
example : check_979647aa11db_33 (List.replicate 11 .no) = .wrongCount := by decide

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文
第三十六条　业主委员会成员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）将业主共有财产出售、出租、出借给他人或者设定担保等侵害业主共有财产权利；
（七）与物业服务人有可能影响其公正履行职责的经济往来或者利益交换；
（八）泄露业主信息；
（九）侵害业主合法权益的其他行为。
业主委员会成员有前款规定的第一项至第五项行为的，由街道办事处、镇人民政府督促业主委员会提请业主大会罢免其资格。在业主委员会成员资格被罢免前，业主委员会应当停止其履行职责，并在物业服务区域内显著位置公示。
分项禁止 · 「业主委员会成员不得实施下列行为：」
-/
def check_979647aa11db_36 := review .prohibition 9
theorem rule_979647aa11db_36 (xs : List Item) :
    check_979647aa11db_36 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_979647aa11db_36 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_979647aa11db_36 (List.replicate 9 .no) = .clear := by decide
example : check_979647aa11db_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_979647aa11db_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文
第二十八条　乘客应当遵守电梯乘用规范，安全乘用电梯。不得有下列行为：
（一）乘用明示禁止使用状态的电梯；
（二）违反安全警示乘用电梯；
（三）超过额定载荷使用电梯；
（四）在电梯内嬉戏、打闹、蹦跳或者在运行的自动扶梯、自动人行道逆行以及在其出入口滞留；
（五）强行开启电梯层门、轿厢门；
（六）拆除和损坏电梯标识标志、紧急报警装置以及电梯安全部件；
（七）其他危及人身安全或者电梯安全运行的行为。
监护人应当履行对被监护人安全乘用电梯的监护义务。
分项禁止 · 「不得有下列行为：」
-/
def check_fc4a37c559f5_28 := review .prohibition 7
theorem rule_fc4a37c559f5_28 (xs : List Item) :
    check_fc4a37c559f5_28 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_fc4a37c559f5_28 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_fc4a37c559f5_28 (List.replicate 7 .no) = .clear := by decide
example : check_fc4a37c559f5_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_fc4a37c559f5_28 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文
第二条　本市行政区域内红色文化资源的调查认定、保护管理和传承利用，适用本条例。
本条例所称红色文化资源，是指新民主主义革命以来，在传播马克思列宁主义和中国共产党团结带领各族人民进行革命、建设、改革开放过程中形成的具有纪念、教育意义或者历史、科学、艺术价值的物质、精神资源。包括：
（一）重要机构、重要会议、重要事件、重要战斗的旧址、遗址、遗迹及纪念设施；
（二）重要人物的故居、旧居、活动地、墓地、遗物及纪念设施；
（三）为纪念烈士修建的陵园、堂馆、碑亭、塔祠、牌坊、塑像、骨灰堂、墓地等设施；
（四）重要文献、音像资料、口述资料、文艺作品及其他可移动实物；
（五）在不同历史时期形成的具有积极意义、激发人民群众团结奋斗的精神资源。
地域和事项 · 「本市行政区域内红色文化资源的调查认定、保护管理和传承利用，适用本条例。」
-/
def domain_0aed0c475d80_2 : Domain := ⟨"山东省", "潍坊市", "红色文化资源的调查认定、保护管理和传承利用", false⟩
def check_0aed0c475d80_2 := route domain_0aed0c475d80_2
theorem rule_0aed0c475d80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0aed0c475d80_2 p c fact other = .included ↔ territory domain_0aed0c475d80_2 p c ∧
    fact domain_0aed0c475d80_2.subject = .yes ∧ (domain_0aed0c475d80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0aed0c475d80_2 p c fact other
example : check_0aed0c475d80_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_0aed0c475d80_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0aed0c475d80_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文
第十八条　红色文化资源保护责任人应当履行下列职责：
（一）进行日常巡查、保养、维护；
（二）采取防火、防盗、防雷、防损毁等安全措施；
（三）发现重大险情或者隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修保养等工作；
（五）法律、法规规定的其他保护责任。
分项义务 · 「红色文化资源保护责任人应当履行下列职责：」
-/
def check_0aed0c475d80_18 := review .obligation 5
theorem rule_0aed0c475d80_18 (xs : List Item) :
    check_0aed0c475d80_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0aed0c475d80_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0aed0c475d80_18 (List.replicate 5 .yes) = .clear := by decide
example : check_0aed0c475d80_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_0aed0c475d80_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文
第四十九条　在道路上驾驶非机动车，应当遵守下列规定：
（一）在没有划分非机动车道的道路，应当靠道路右侧边缘行驶，不得在排队等候或者缓慢行驶的机动车之间穿行；
（二）驾驶人不得以手持方式使用通讯工具，不得双手离把；
（三）经过公交停靠站时减速慢行，注意避让上下公交车的人员；
（四）与相邻行驶的车辆保持安全距离，在与行人混行的道路上注意避让行人；
（五）通过设有危险标志的路段时，减速慢行或者下车推行；
（六）不得牵引动物；
（七）法律、法规规定的其他情形。
电动自行车上道路行驶时，驾驶人、乘坐人员应当规范佩戴安全头盔。
分项义务 · 「在道路上驾驶非机动车，应当遵守下列规定：」
-/
def check_3b38080ff161_49 := review .obligation 7
theorem rule_3b38080ff161_49 (xs : List Item) :
    check_3b38080ff161_49 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3b38080ff161_49 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3b38080ff161_49 (List.replicate 7 .yes) = .clear := by decide
example : check_3b38080ff161_49 (List.replicate 7 .unknown) = .pending := by decide
example : check_3b38080ff161_49 (List.replicate 6 .no) = .wrongCount := by decide

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文
第六条　青州市人民政府建立青州古城保护联席会议（以下简称联席会议）制度。联席会议负责研究解决青州古城保护管理工作中的重大问题，统筹协调相关部门职责分工，加强联合执法和监督管理。
青州市人民政府设立青州古城保护管理机构，具体负责青州古城保护管理工作，主要履行下列职责：
（一）贯彻执行有关法律、法规、规章；
（二）落实联席会议作出的决议决定；
（三）编制青州古城总体发展规划及业态布局方案；
（四）制订实施青州古城保护、管理和建设等措施，会同有关单位做好青州古城内不可移动文物、历史建筑及民居保护修缮工作；
（五）编制、实施青州古城旅游规划，负责青州古城文化旅游产业调研及宣传工作；
（六）牵头管理青州古城重点保护区域的消防安全、交通秩序、环境秩序、食品药品安全、经营秩序等工作，负责有关安全生产工作；
（七）负责相关国有资产的经营与管理；
（八）其他青州古城规划、保护、管理和利用的职责。
分项义务 · 「青州市人民政府设立青州古城保护管理机构，具体负责青州古城保护管理工作，主要履行下列职责：」
-/
def check_b4d17d614b45_6 := review .obligation 8
theorem rule_b4d17d614b45_6 (xs : List Item) :
    check_b4d17d614b45_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b4d17d614b45_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b4d17d614b45_6 (List.replicate 8 .yes) = .clear := by decide
example : check_b4d17d614b45_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_b4d17d614b45_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文
第二条　本市行政区域内风筝文化产业发展与促进、文化传承与交流、品牌培育与保护及其监督管理等活动，适用本条例。
本条例所称风筝文化产业，是指风筝文化产品的研发、生产、销售以及与风筝文化相关的活动的集合。
地域和事项 · 「本市行政区域内风筝文化产业发展与促进、文化传承与交流、品牌培育与保护及其监督管理等活动，适用本条例。」
-/
def domain_167b85096c28_2 : Domain := ⟨"山东省", "潍坊市", "风筝文化产业发展与促进、文化传承与交流、品牌培育与保护及其监督管理等活动", false⟩
def check_167b85096c28_2 := route domain_167b85096c28_2
theorem rule_167b85096c28_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_167b85096c28_2 p c fact other = .included ↔ territory domain_167b85096c28_2 p c ∧
    fact domain_167b85096c28_2.subject = .yes ∧ (domain_167b85096c28_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_167b85096c28_2 p c fact other
example : check_167b85096c28_2 "山东省" "潍坊市" (fun _ => .yes) .no = .included := by decide
example : check_167b85096c28_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_167b85096c28_2 "山东省" "潍坊市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
