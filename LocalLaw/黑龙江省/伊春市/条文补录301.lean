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

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文
第二条　本市行政区域内废弃食用菌包污染环境防治及其监督管理，适用本条例。
本条例所称废弃食用菌包，是指在食用菌生产活动中产生的丧失原有利用价值或者虽未丧失利用价值但被抛弃或者放弃的培养物和外包装构成的废弃物。
地域和事项 · 「本市行政区域内废弃食用菌包污染环境防治及其监督管理，适用本条例。」
-/
def domain_104cfee60a20_2 : Domain := ⟨"黑龙江省", "伊春市", "废弃食用菌包污染环境防治及其监督管理", false⟩
def check_104cfee60a20_2 := route domain_104cfee60a20_2
theorem rule_104cfee60a20_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_104cfee60a20_2 p c fact other = .included ↔ territory domain_104cfee60a20_2 p c ∧
    fact domain_104cfee60a20_2.subject = .yes ∧ (domain_104cfee60a20_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_104cfee60a20_2 p c fact other
example : check_104cfee60a20_2 "黑龙江省" "伊春市" (fun _ => .yes) .no = .included := by decide
example : check_104cfee60a20_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_104cfee60a20_2 "黑龙江省" "伊春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第三十二条　以划拨方式取得国有土地使用权的建设项目，在依法报送有关部门批准或者核准前，向市、县（市）城乡规划主管部门申请核发选址意见书时，应当提交下列材料：
（一）建设项目选址申请书；
（二）符合规划审批要求且能够反映拟建项目用地位置以及周围空间关系的现状地形图或者拟建地块控制性详细规划用地分图；
（三）建设项目土地证明文件。
市政管线工程项目应当提供拟建工程示意图。
分项义务 · 「以划拨方式取得国有土地使用权的建设项目，在依法报送有关部门批准或者核准前，向市、县（市）城乡规划主管部门申请核发选址意见书时，应当提交下列材料：」
-/
def check_e661935c6fa3_32 := review .obligation 3
theorem rule_e661935c6fa3_32 (xs : List Item) :
    check_e661935c6fa3_32 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e661935c6fa3_32 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e661935c6fa3_32 (List.replicate 3 .yes) = .clear := by decide
example : check_e661935c6fa3_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_e661935c6fa3_32 (List.replicate 2 .no) = .wrongCount := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第三十三条　以出让方式取得国有土地使用权的建设项目，建设单位向市、县（市）城乡规划主管部门领取建设用地规划许可证时，应当提交下列材料：
（一）建设项目用地规划许可申请书；
（二）建设项目批准、核准、备案文件；
（三）国有土地使用权出让合同。
以划拨方式取得国有土地使用权的建设项目，建设单位向市、县（市）城乡规划主管部门申请建设用地规划许可证时，应当提供前款第一项、第二项规定的材料。
因转让国有土地使用权等原因，致使建设主体名称变更的，建设单位或者个人应当持国有土地使用权转让合同，变更后的建设项目批准、核准、备案文件，原建设用地规划许可证，向城乡规划主管部门申请换发建设用地规划许可证。
转让国有土地使用权不得变更规划条件。
分项义务 · 「以出让方式取得国有土地使用权的建设项目，建设单位向市、县（市）城乡规划主管部门领取建设用地规划许可证时，应当提交下列材料：」
-/
def check_e661935c6fa3_33 := review .obligation 3
theorem rule_e661935c6fa3_33 (xs : List Item) :
    check_e661935c6fa3_33 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e661935c6fa3_33 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e661935c6fa3_33 (List.replicate 3 .yes) = .clear := by decide
example : check_e661935c6fa3_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_e661935c6fa3_33 (List.replicate 2 .no) = .wrongCount := by decide

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文
第三十四条　建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：
（一）建设工程规划许可申请书；
（二）使用土地的有关证明文件；
（三）建设工程设计方案。
属于原有建筑物改建、扩建的，还应当提供房屋产权证明。
建设工程设计方案包括：修建性详细规划图、竖向规划图、管线综合工程规划图、建筑设计方案鸟瞰图和单体效果图、建设工程施工平面图、立面图、剖面图等。
分项义务 · 「建设单位或者个人申请办理建设工程规划许可证，应当提交下列材料：」
-/
def check_e661935c6fa3_34 := review .obligation 3
theorem rule_e661935c6fa3_34 (xs : List Item) :
    check_e661935c6fa3_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e661935c6fa3_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e661935c6fa3_34 (List.replicate 3 .yes) = .clear := by decide
example : check_e661935c6fa3_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_e661935c6fa3_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，坚持社会主义核心价值体系，符合社会主义道德规范，维护公序良俗，引领社会风尚，推动社会进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_4fdea2e1b9e2_2 : Domain := ⟨"黑龙江省", "伊春市", "文明行为促进工作", false⟩
def check_4fdea2e1b9e2_2 := route domain_4fdea2e1b9e2_2
theorem rule_4fdea2e1b9e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4fdea2e1b9e2_2 p c fact other = .included ↔ territory domain_4fdea2e1b9e2_2 p c ∧
    fact domain_4fdea2e1b9e2_2.subject = .yes ∧ (domain_4fdea2e1b9e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4fdea2e1b9e2_2 p c fact other
example : check_4fdea2e1b9e2_2 "黑龙江省" "伊春市" (fun _ => .yes) .no = .included := by decide
example : check_4fdea2e1b9e2_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4fdea2e1b9e2_2 "黑龙江省" "伊春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第十条　餐厨废弃物产生单位和其他生产经营者应当遵守下列规定：
（一）履行餐厨废弃物源头减量义务，将餐厨废弃物交由具备相应资质条件的单位进行无害化处理；
（二）使用专用收集容器存放餐厨废弃物，在经营场所适当位置设置容器存放点，保持容器密闭整洁，不得影响市容环境卫生，不得混入餐具、玻璃、塑料、废纸等其他垃圾；
（三）不得将餐厨废弃物排入公共排水设施、河道、公共厕所和其他生活垃圾收集设施；
（四）法律、法规的其他规定。
鼓励废弃食用油脂产生较多的单位设置隔油池或者安装油水分离器等设施。
分项义务 · 「餐厨废弃物产生单位和其他生产经营者应当遵守下列规定：」
-/
def check_7e07b7ef9d38_10 := review .obligation 4
theorem rule_7e07b7ef9d38_10 (xs : List Item) :
    check_7e07b7ef9d38_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7e07b7ef9d38_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7e07b7ef9d38_10 (List.replicate 4 .yes) = .clear := by decide
example : check_7e07b7ef9d38_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_7e07b7ef9d38_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文
第十二条　餐厨废弃物处置单位应当遵守下列规定：
（一）按照国家有关规定和标准配备餐厨废弃物处置设施、设备，并定期维护，保证其正常运行；
（二）按照国家有关规定和标准处置餐厨废弃物及产生的污水、废气、废渣、粉尘等，防止二次污染；
（三）不得将餐厨废弃物转交给不具备相应资质条件的单位处置；
（四）法律、法规的其他规定。
分项义务 · 「餐厨废弃物处置单位应当遵守下列规定：」
-/
def check_7e07b7ef9d38_12 := review .obligation 4
theorem rule_7e07b7ef9d38_12 (xs : List Item) :
    check_7e07b7ef9d38_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7e07b7ef9d38_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7e07b7ef9d38_12 (List.replicate 4 .yes) = .clear := by decide
example : check_7e07b7ef9d38_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_7e07b7ef9d38_12 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
