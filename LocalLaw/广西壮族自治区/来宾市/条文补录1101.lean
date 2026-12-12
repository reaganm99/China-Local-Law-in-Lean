import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第五条（节选）　市、城区人民政府应当加强停车场管理工作的组织领导，建立协调机制，研究解决停车场规划、建设和监督管理等方面的重大问题，加大对停车场建设管理的资金投入。
并列四项任务
-/
def check_e272a4ac54cd_5 : Rule := ⟨"市、城区人民政府", "加强停车场管理工作的组织领导", "建立协调机制", ["研究解决停车场规划、建设和监督管理等方面的重大问题", "加大对停车场建设管理的资金投入"]⟩
theorem rule_e272a4ac54cd_5 (x : Record) :
    review check_e272a4ac54cd_5 x = .missing ↔ gap check_e272a4ac54cd_5 x :=
  missing_iff check_e272a4ac54cd_5 x
example : tests check_e272a4ac54cd_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第八条（节选）　农贸市场行业组织应当发挥诚信自律作用，促进行业规范有序发展。
并列两项任务
-/
def check_114f15131365_8 : Rule := ⟨"农贸市场行业组织", "发挥诚信自律作用", "促进行业规范有序发展", []⟩
theorem rule_114f15131365_8 (x : Record) :
    review check_114f15131365_8 x = .missing ↔ gap check_114f15131365_8 x :=
  missing_iff check_114f15131365_8 x
example : tests check_114f15131365_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第十条（节选）　市、县（市、区）人民政府应当落实国家优惠政策，发挥财政资金、土地供应等引导示范作用，鼓励各类投资主体投资建设和升级改造农贸市场。
并列三项任务
-/
def check_114f15131365_10 : Rule := ⟨"市、县（市、区）人民政府", "落实国家优惠政策", "发挥财政资金、土地供应等引导示范作用", ["鼓励各类投资主体投资建设和升级改造农贸市场"]⟩
theorem rule_114f15131365_10 (x : Record) :
    review check_114f15131365_10 x = .missing ↔ gap check_114f15131365_10 x :=
  missing_iff check_114f15131365_10 x
example : tests check_114f15131365_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十三条（节选）　市、北之江流域县（区）人民政府应当加强北之江流域城镇污水集中处理设施及配套管网的规划、建设，优先保障北之江干流及支流沿岸重点乡镇污水集中处理设施和配套管网的建设，提高污水集中处理率；
并列三项任务
-/
def check_657404751534_33 : Rule := ⟨"市、北之江流域县（区）人民政府", "加强北之江流域城镇污水集中处理设施及配套管网的规划、建设", "优先保障北之江干流及支流沿岸重点乡镇污水集中处理设施和配套管网的建设", ["提高污水集中处理率"]⟩
theorem rule_657404751534_33 (x : Record) :
    review check_657404751534_33 x = .missing ↔ gap check_657404751534_33 x :=
  missing_iff check_657404751534_33 x
example : tests check_657404751534_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十条（节选）　市、县（市、区）人民政府应当制定、实施秸秆综合利用方案，建立、健全秸秆收集、储存、运输、转化、利用体系，推进秸秆肥料化、饲料化、燃料化、基料化和原料化利用。
并列三项任务
-/
def check_cc5b01ca839c_20 : Rule := ⟨"市、县（市、区）人民政府", "制定、实施秸秆综合利用方案", "建立、健全秸秆收集、储存、运输、转化、利用体系", ["推进秸秆肥料化、饲料化、燃料化、基料化和原料化利用"]⟩
theorem rule_cc5b01ca839c_20 (x : Record) :
    review check_cc5b01ca839c_20 x = .missing ↔ gap check_cc5b01ca839c_20 x :=
  missing_iff check_cc5b01ca839c_20 x
example : tests check_cc5b01ca839c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第八条（节选）　燃气管理部门应当加强高层建筑燃气安全监督管理工作，督促燃气经营者指导高层建筑燃气用户安全用气并对高层建筑的燃气设施定期进行安全检查、排除隐患；
并列两项任务
-/
def check_414f7201db68_8 : Rule := ⟨"燃气管理部门", "加强高层建筑燃气安全监督管理工作", "督促燃气经营者指导高层建筑燃气用户安全用气并对高层建筑的燃气设施定期进行安全检查、排除隐患", []⟩
theorem rule_414f7201db68_8 (x : Record) :
    review check_414f7201db68_8 x = .missing ↔ gap check_414f7201db68_8 x :=
  missing_iff check_414f7201db68_8 x
example : tests check_414f7201db68_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
