import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十一条（节选）　编制中小学校、幼儿园专项规划，应当综合考虑人口容量、分布以及交通、环境和城镇化进程等因素，选址和规划设计应当按照国家、省有关规定执行，并且符合下列标准：（一）每千人口按照四十五名幼儿配套建设相应规模幼儿园，生均用地面积不低于十五平方米，服务半径不宜超过三百米；（二）每千人口按照一百名小学生配套建设相应规模小学，二十四个教学班以下的生均用地面积不低于十八平方米，三十个教学班以上的生均用地面积不低于十七平方米，服务半径不宜超过五百米；（三）每千人口按照五十名初中生配套建设相应规模初中，二十四个教学班以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米，服务半径不宜超过一千米；（四）每千人口按照三十名高中生配套建设相应规模普通高中，二十四个教学班以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米。
按项核对办理要求
-/
def check_1854fdbb75aa_11 : Rule :=
  ⟨"编制中小学校、幼儿园专项规划，应当综合考虑人口容量、分布以及交通、环境和城镇化进程等因素，选址和规划设计应当按照国家、省有关规定执行，并且符合下列标准：", .duty, ["每千人口按照四十五名幼儿配套建设相应规模幼儿园，生均用地面积不低于十五平方米，服务半径不宜超过三百米", "每千人口按照一百名小学生配套建设相应规模小学，二十四个教学班以下的生均用地面积不低于十八平方米，三十个教学班以上的生均用地面积不低于十七平方米，服务半径不宜超过五百米", "每千人口按照五十名初中生配套建设相应规模初中，二十四个教学班以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米，服务半径不宜超过一千米", "每千人口按照三十名高中生配套建设相应规模普通高中，二十四个教学班以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米"]⟩
theorem rule_1854fdbb75aa_11 (i : Nat) (e : Evidence) :
    review check_1854fdbb75aa_11 i e = positive check_1854fdbb75aa_11.mode ↔
    e.scope check_1854fdbb75aa_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1854fdbb75aa_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1854fdbb75aa_11 i e
example : tests check_1854fdbb75aa_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局、建设完善下列公共服务设施：（一）道路、公交站亭、停车位、交通标志标线等交通设施；（二）盲道、坡道、电梯等无障碍设施；（三）公共厕所、垃圾中转站、污水处理厂等环卫设施；（四）体育场（馆）、图书馆、影剧院等公共文化设施；（五）公园、广场等休闲娱乐设施；（六）广告栏、宣传栏等广告宣传设施；（七）与文明行为促进工作有关的其他设施。
按项核对办理要求
-/
def check_72fe52c6eb0c_22 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当科学规划、合理布局、建设完善下列公共服务设施：", .duty, ["道路、公交站亭、停车位、交通标志标线等交通设施", "盲道、坡道、电梯等无障碍设施", "公共厕所、垃圾中转站、污水处理厂等环卫设施", "体育场（馆）、图书馆、影剧院等公共文化设施", "公园、广场等休闲娱乐设施", "广告栏、宣传栏等广告宣传设施", "与文明行为促进工作有关的其他设施"]⟩
theorem rule_72fe52c6eb0c_22 (i : Nat) (e : Evidence) :
    review check_72fe52c6eb0c_22 i e = positive check_72fe52c6eb0c_22.mode ↔
    e.scope check_72fe52c6eb0c_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72fe52c6eb0c_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72fe52c6eb0c_22 i e
example : tests check_72fe52c6eb0c_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
