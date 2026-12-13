import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十九条（节选）　违反本规定第二十二条第三款，将老年人福利设施挪作他用的，由市或县（市、区）老龄委员会办公室责令其限期恢复原使用性质；逾期不恢复的，由老龄委员会办公室会同同级人民政府有关部门追回其按本规定免交的全部费用，并由有关部门按照有关法律、法规给予处理。
后续条件和初始情形分开核对
-/
def check_a7c6648bb08a_29 : Rule :=
  ⟨"违反本规定第二十二条第三款，将老年人福利设施挪作他用的", "由市或县（市、区）老龄委员会办公室责令其限期恢复原使用性质", "逾期不恢复的", "由老龄委员会办公室会同同级人民政府有关部门追回其按本规定免交的全部费用，并由有关部门按照有关法律、法规给予处理", .later⟩
theorem rule_a7c6648bb08a_29 (e : Evidence) :
    ((review check_a7c6648bb08a_29 e).1 = .refer check_a7c6648bb08a_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a7c6648bb08a_29.first = .yes) ∧
    ((review check_a7c6648bb08a_29 e).2 = .refer check_a7c6648bb08a_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a7c6648bb08a_29.second = .yes ∧ additional check_a7c6648bb08a_29 e = .yes) :=
  review_iff check_a7c6648bb08a_29 e
set_option maxRecDepth 4096 in
example : tests check_a7c6648bb08a_29 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第二十一条（节选）　在历下区、市中区、槐荫区、天桥区、历城区设置大型户外广告的，向市行政审批服务部门申请许可；在其他区县设置大型户外广告的，向所在区县行政审批服务部门申请许可。
两处明示条件及对应事项核对
-/
def check_3dd15d4afca7_21 : Rule :=
  ⟨"在历下区、市中区、槐荫区、天桥区、历城区设置大型户外广告的", "向市行政审批服务部门申请许可", "在其他区县设置大型户外广告的", "向所在区县行政审批服务部门申请许可", .independent⟩
theorem rule_3dd15d4afca7_21 (e : Evidence) :
    ((review check_3dd15d4afca7_21 e).1 = .refer check_3dd15d4afca7_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3dd15d4afca7_21.first = .yes) ∧
    ((review check_3dd15d4afca7_21 e).2 = .refer check_3dd15d4afca7_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3dd15d4afca7_21.second = .yes ∧ additional check_3dd15d4afca7_21 e = .yes) :=
  review_iff check_3dd15d4afca7_21 e
set_option maxRecDepth 4096 in
example : tests check_3dd15d4afca7_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十条（节选）　村办企业、事业单位能构成立档单位的，其档案可以独立构成全宗，自行管理；不能构成立档单位的，由行政村集中统一管理。
两处明示条件及对应事项核对
-/
def check_3e43724c290b_10 : Rule :=
  ⟨"村办企业、事业单位能构成立档单位的", "其档案可以独立构成全宗，自行管理", "不能构成立档单位的", "由行政村集中统一管理", .independent⟩
theorem rule_3e43724c290b_10 (e : Evidence) :
    ((review check_3e43724c290b_10 e).1 = .refer check_3e43724c290b_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3e43724c290b_10.first = .yes) ∧
    ((review check_3e43724c290b_10 e).2 = .refer check_3e43724c290b_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3e43724c290b_10.second = .yes ∧ additional check_3e43724c290b_10 e = .yes) :=
  review_iff check_3e43724c290b_10 e
set_option maxRecDepth 4096 in
example : tests check_3e43724c290b_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
