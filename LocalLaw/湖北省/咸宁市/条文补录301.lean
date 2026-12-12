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

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第二条　本条例适用于本市行政区域内农村生活垃圾的清扫、分类、投放、收集、运输、处置及其监督管理等活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、法规规定视为生活垃圾的固体废物。
工业固体废物、建筑垃圾、农业固体废物、危险废物等其他固体废物按照相关法律、法规进行管理。
地域和事项 · 「本条例适用于本市行政区域内农村生活垃圾的清扫、分类、投放、收集、运输、处置及其监督管理等活动。」
-/
def domain_1e8ce9ade0f5_2 : Domain := ⟨"湖北省", "咸宁市", "农村生活垃圾的清扫、分类、投放、收集、运输、处置及其监督管理等活动", false⟩
def check_1e8ce9ade0f5_2 := route domain_1e8ce9ade0f5_2
theorem rule_1e8ce9ade0f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e8ce9ade0f5_2 p c fact other = .included ↔ territory domain_1e8ce9ade0f5_2 p c ∧
    fact domain_1e8ce9ade0f5_2.subject = .yes ∧ (domain_1e8ce9ade0f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e8ce9ade0f5_2 p c fact other
example : check_1e8ce9ade0f5_2 "湖北省" "咸宁市" (fun _ => .yes) .no = .included := by decide
example : check_1e8ce9ade0f5_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e8ce9ade0f5_2 "湖北省" "咸宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文
第二十三条　从事农村生活垃圾收集和运输活动应当遵守下列规定：
（一）及时清运生活垃圾；
（二）采取密闭方式分类收集和分类运输生活垃圾，不得在运输过程中沿途丢弃、遗撒生活垃圾；
（三）及时清理作业场地，保持生活垃圾收集容器、转运站及其周边环境干净整洁；
（四）加强生活垃圾运输管理，对垃圾分类运输车辆作业信息、行驶轨迹进行实时监控；
（五）法律、法规的其他规定。
分项义务 · 「从事农村生活垃圾收集和运输活动应当遵守下列规定：」
-/
def check_1e8ce9ade0f5_23 := review .obligation 5
theorem rule_1e8ce9ade0f5_23 (xs : List Item) :
    check_1e8ce9ade0f5_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1e8ce9ade0f5_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1e8ce9ade0f5_23 (List.replicate 5 .yes) = .clear := by decide
example : check_1e8ce9ade0f5_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_1e8ce9ade0f5_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文
第二条　本市行政区域内古桂花树的保护管理，适用本条例。
本条例所称古桂花树是指树龄在一百年以上的桂花树。
地域和事项 · 「本市行政区域内古桂花树的保护管理，适用本条例。」
-/
def domain_1d395759dc42_2 : Domain := ⟨"湖北省", "咸宁市", "古桂花树的保护管理", false⟩
def check_1d395759dc42_2 := route domain_1d395759dc42_2
theorem rule_1d395759dc42_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d395759dc42_2 p c fact other = .included ↔ territory domain_1d395759dc42_2 p c ∧
    fact domain_1d395759dc42_2.subject = .yes ∧ (domain_1d395759dc42_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d395759dc42_2 p c fact other
example : check_1d395759dc42_2 "湖北省" "咸宁市" (fun _ => .yes) .no = .included := by decide
example : check_1d395759dc42_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d395759dc42_2 "湖北省" "咸宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文
第十六条　县（市、区）古民居保护规划应当包括下列内容：
（一）保护原则、保护内容、保护要求；
（二）古民居及其周边环境现状以及存在的问题；
（三）古民居核心保护范围和建设控制地带的划定，以及相应的保护方案和建设控制要求；
（四）改善基础设施、公共服务设施、居住环境的方案；
（五）古民居资源开发利用的内容和规划；
（六）保护规划实施方案。
分项义务 · 「县（市、区）古民居保护规划应当包括下列内容：」
-/
def check_d2cb3a6c9dc7_16 := review .obligation 6
theorem rule_d2cb3a6c9dc7_16 (xs : List Item) :
    check_d2cb3a6c9dc7_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d2cb3a6c9dc7_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d2cb3a6c9dc7_16 (List.replicate 6 .yes) = .clear := by decide
example : check_d2cb3a6c9dc7_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_d2cb3a6c9dc7_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文
第二条　本市行政区域内地热资源的规划、勘探、开采和利用，适用本条例。
地域和事项 · 「本市行政区域内地热资源的规划、勘探、开采和利用，适用本条例。」
-/
def domain_78057e6cea68_2 : Domain := ⟨"湖北省", "咸宁市", "地热资源的规划、勘探、开采和利用", false⟩
def check_78057e6cea68_2 := route domain_78057e6cea68_2
theorem rule_78057e6cea68_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78057e6cea68_2 p c fact other = .included ↔ territory domain_78057e6cea68_2 p c ∧
    fact domain_78057e6cea68_2.subject = .yes ∧ (domain_78057e6cea68_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78057e6cea68_2 p c fact other
example : check_78057e6cea68_2 "湖北省" "咸宁市" (fun _ => .yes) .no = .included := by decide
example : check_78057e6cea68_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78057e6cea68_2 "湖北省" "咸宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文
第二条　本市行政区域内城市建成区和市、县（市、区）人民政府确定并公告的其他区域实施城市管理，适用本条例。
本条例所称城市管理，包括市容环境卫生管理、园林绿化管理、市政公用设施运行管理，以及市、县（市、区）人民政府依法确定的，与城市管理相关、需要纳入统一管理的公共空间秩序管理、违法建设治理、生态环境管理、交通管理、应急管理等事项。
地域和事项 · 「本市行政区域内城市建成区和市、县（市、区）人民政府确定并公告的其他区域实施城市管理，适用本条例。」
-/
def domain_750efd66a66d_2 : Domain := ⟨"湖北省", "咸宁市", "城市建成区和市、县（市、区）人民政府确定并公告的其他区域实施城市管理", false⟩
def check_750efd66a66d_2 := route domain_750efd66a66d_2
theorem rule_750efd66a66d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_750efd66a66d_2 p c fact other = .included ↔ territory domain_750efd66a66d_2 p c ∧
    fact domain_750efd66a66d_2.subject = .yes ∧ (domain_750efd66a66d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_750efd66a66d_2 p c fact other
example : check_750efd66a66d_2 "湖北省" "咸宁市" (fun _ => .yes) .no = .included := by decide
example : check_750efd66a66d_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_750efd66a66d_2 "湖北省" "咸宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，弘扬社会主义核心价值观，符合社会主义道德要求，维护公序良俗，推动社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_fadb820f5d6d_2 : Domain := ⟨"湖北省", "咸宁市", "的文明行为促进工作", false⟩
def check_fadb820f5d6d_2 := route domain_fadb820f5d6d_2
theorem rule_fadb820f5d6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fadb820f5d6d_2 p c fact other = .included ↔ territory domain_fadb820f5d6d_2 p c ∧
    fact domain_fadb820f5d6d_2.subject = .yes ∧ (domain_fadb820f5d6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fadb820f5d6d_2 p c fact other
example : check_fadb820f5d6d_2 "湖北省" "咸宁市" (fun _ => .yes) .no = .included := by decide
example : check_fadb820f5d6d_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fadb820f5d6d_2 "湖北省" "咸宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文
第二条　本条例适用于本市行政区域内既有住宅加装电梯及其相关活动。
本条例所称既有住宅，是指已建成投入使用、具有合法权属证明或者合法报批手续、未列入房屋征收计划、未被鉴定为危房、非单一产权的四层及以上住宅。
地域和事项 · 「本条例适用于本市行政区域内既有住宅加装电梯及其相关活动。」
-/
def domain_d9457914818a_2 : Domain := ⟨"湖北省", "咸宁市", "既有住宅加装电梯及其相关活动", false⟩
def check_d9457914818a_2 := route domain_d9457914818a_2
theorem rule_d9457914818a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9457914818a_2 p c fact other = .included ↔ territory domain_d9457914818a_2 p c ∧
    fact domain_d9457914818a_2.subject = .yes ∧ (domain_d9457914818a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9457914818a_2 p c fact other
example : check_d9457914818a_2 "湖北省" "咸宁市" (fun _ => .yes) .no = .included := by decide
example : check_d9457914818a_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9457914818a_2 "湖北省" "咸宁市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
