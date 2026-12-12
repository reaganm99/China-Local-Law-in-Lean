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

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文
第六条　县（市、区）人民政府履行下列职责：
（一）制定乡村清洁政策措施，负责督促、检查、考核，确保乡村清洁工作有序推进；
（二）统筹规划建设垃圾处置、污水处理、废弃物收集处置、乡村卫生公厕等乡村清洁设施，并履行监管职责；
（三）推广使用垃圾、污水、废弃物等的处理新产品、新技术；
（四）其他有关乡村清洁工作的职责。
分项义务 · 「县（市、区）人民政府履行下列职责：」
-/
def check_27e85ef42534_6 := review .obligation 4
theorem rule_27e85ef42534_6 (xs : List Item) :
    check_27e85ef42534_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_27e85ef42534_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_27e85ef42534_6 (List.replicate 4 .yes) = .clear := by decide
example : check_27e85ef42534_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_27e85ef42534_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文
第八条　乡（镇）人民政府、街道办事处履行下列职责：
（一）制定乡村清洁工作计划，落实乡村清洁责任制，实施或者协助实施乡村清洁基础设施建设，并按照权属关系负责维护和管理，保障正常运行；
（二）组织开展垃圾、废弃物的转运和处置，采取有效方式治理污水；
（三）建立乡村清洁巡查、监督、举报和经费收支管理等制度，指导村（居）民委员会以及有关单位开展乡村清洁活动；
（四）组织、引导公民参与乡村清洁活动，绿化、美化乡村环境；
（五）其他有关乡村清洁工作的职责。
分项义务 · 「乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_27e85ef42534_8 := review .obligation 5
theorem rule_27e85ef42534_8 (xs : List Item) :
    check_27e85ef42534_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27e85ef42534_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27e85ef42534_8 (List.replicate 5 .yes) = .clear := by decide
example : check_27e85ef42534_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_27e85ef42534_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文
第十七条　任何单位和个人应当自觉维护乡村清洁，不得从事下列行为：
（一）随意丢弃、倾倒、抛撒、堆放、焚烧生产生活垃圾；
（二）在指定地点以外堆放、倾倒、弃置建筑垃圾；
（三）占用道路、广场等公共场所堆放农家肥、秸秆、建筑材料等物料；
（四）弃置农药、化肥、饲料包装物和农用薄膜、育苗器具等农业固体废物；
（五）随意弃置病死动物和病害动物产品；
（六）违规排放粪便、污水；
（七）侵占、损毁乡村卫生公厕、垃圾和污水处理等公共设施；
（八）其他破坏乡村清洁的行为。
分项禁止 · 「任何单位和个人应当自觉维护乡村清洁，不得从事下列行为：」
-/
def check_27e85ef42534_17 := review .prohibition 8
theorem rule_27e85ef42534_17 (xs : List Item) :
    check_27e85ef42534_17 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_27e85ef42534_17 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_27e85ef42534_17 (List.replicate 8 .no) = .clear := by decide
example : check_27e85ef42534_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_27e85ef42534_17 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文
第二条　本市行政区域内的养老服务及其发展促进、监督管理等工作，适用本条例。
本条例所称的养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本市行政区域内的养老服务及其发展促进、监督管理等工作，适用本条例。」
-/
def domain_0acd04453aeb_2 : Domain := ⟨"云南省", "昭通市", "的养老服务及其发展促进、监督管理等工作", false⟩
def check_0acd04453aeb_2 := route domain_0acd04453aeb_2
theorem rule_0acd04453aeb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0acd04453aeb_2 p c fact other = .included ↔ territory domain_0acd04453aeb_2 p c ∧
    fact domain_0acd04453aeb_2.subject = .yes ∧ (domain_0acd04453aeb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0acd04453aeb_2 p c fact other
example : check_0acd04453aeb_2 "云南省" "昭通市" (fun _ => .yes) .no = .included := by decide
example : check_0acd04453aeb_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0acd04453aeb_2 "云南省" "昭通市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第十五条　市容与环境卫生责任人在责任区内应当履行下列责任：
（一）按照规定设置环境卫生设施，并保持整洁、完好；
（二）按照责任分工定时清扫、保洁，及时清除责任区内的违法广告、标语、传单等；
（三）保持市容整洁，劝阻或者举报乱停车、乱设摊、乱搭建、乱吊挂、乱占用等行为；
（四）市容与环境卫生管理规定以及责任书约定的其他责任。
从事市容与环境卫生作业，应当遵循作业规范，减少对道路交通和市民的影响。
分项义务 · 「市容与环境卫生责任人在责任区内应当履行下列责任：」
-/
def check_7e1e9b627027_15 := review .obligation 4
theorem rule_7e1e9b627027_15 (xs : List Item) :
    check_7e1e9b627027_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7e1e9b627027_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7e1e9b627027_15 (List.replicate 4 .yes) = .clear := by decide
example : check_7e1e9b627027_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_7e1e9b627027_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文
第二十条　运输建筑垃圾、生活垃圾等城市垃圾的车辆，应当遵守下列规定：
（一）密闭或者遮盖运输；
（二）不得沿途抛、撒、滴、漏；
（三）按照规定的时间和线路运送到指定场地。
分项义务 · 「运输建筑垃圾、生活垃圾等城市垃圾的车辆，应当遵守下列规定：」
-/
def check_7e1e9b627027_20 := review .obligation 3
theorem rule_7e1e9b627027_20 (xs : List Item) :
    check_7e1e9b627027_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7e1e9b627027_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7e1e9b627027_20 (List.replicate 3 .yes) = .clear := by decide
example : check_7e1e9b627027_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_7e1e9b627027_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_dadf61f4a22f_2 : Domain := ⟨"云南省", "昭通市", "的文明行为促进及其相关工作", false⟩
def check_dadf61f4a22f_2 := route domain_dadf61f4a22f_2
theorem rule_dadf61f4a22f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dadf61f4a22f_2 p c fact other = .included ↔ territory domain_dadf61f4a22f_2 p c ∧
    fact domain_dadf61f4a22f_2.subject = .yes ∧ (domain_dadf61f4a22f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dadf61f4a22f_2 p c fact other
example : check_dadf61f4a22f_2 "云南省" "昭通市" (fun _ => .yes) .no = .included := by decide
example : check_dadf61f4a22f_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dadf61f4a22f_2 "云南省" "昭通市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
