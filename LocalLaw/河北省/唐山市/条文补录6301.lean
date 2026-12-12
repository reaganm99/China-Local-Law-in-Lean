import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第六条（节选）　各级人民政府及其部门，市、县级人民政府派出机构，国家和省直驻唐山有关单位，法律、法规授权的具有管理公共事务职能的组织以及承担公共服务职能的企业事业单位等承办单位，应当按照各自职责，建立健全工作制度，
明示办理依据核对
-/
def check_1880feb9a82f_6 : Rule :=
  ⟨"各级人民政府及其部门，市、县级人民政府派出机构，国家和省直驻唐山有关单位，法律、法规授权的具有管理公共事务职能的组织以及承担公共服务职能的企业事业单位等承办单位，应当", false, "按照各自职责", "建立健全工作制度", .division, false⟩
theorem rule_1880feb9a82f_6 (e : Evidence) :
    review check_1880feb9a82f_6 e = .met ↔ observed check_1880feb9a82f_6 e :=
  met_iff check_1880feb9a82f_6 e
example : tests check_1880feb9a82f_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十条（节选）　市、县级人民政府城市供水主管部门和生态环境、卫生健康等部门，应当按照职责分工定期监测水源水质和生活饮用水水质，
明示办理依据核对
-/
def check_8f7c494d0a49_10 : Rule :=
  ⟨"市、县级人民政府城市供水主管部门和生态环境、卫生健康等部门，应当", false, "按照职责分工", "定期监测水源水质和生活饮用水水质", .division, false⟩
theorem rule_8f7c494d0a49_10 (e : Evidence) :
    review check_8f7c494d0a49_10 e = .met ↔ observed check_8f7c494d0a49_10 e :=
  met_iff check_8f7c494d0a49_10 e
example : tests check_8f7c494d0a49_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第十六条（节选）　井盖、雨箅、透水铺装、下凹式绿地溢流井等设施出现缺损、移位、堵塞、塌陷、丢失或者其他安全隐患的，所有权人或者管理人应当按照规定在显著位置设置警示标志等防护措施，
明示办理依据核对
-/
def check_2c9bd2872cb0_16 : Rule :=
  ⟨"井盖、雨箅、透水铺装、下凹式绿地溢流井等设施出现缺损、移位、堵塞、塌陷、丢失或者其他安全隐患的，所有权人或者管理人应当", false, "按照规定", "在显著位置设置警示标志等防护措施", .rules, false⟩
theorem rule_2c9bd2872cb0_16 (e : Evidence) :
    review check_2c9bd2872cb0_16 e = .met ↔ observed check_2c9bd2872cb0_16 e :=
  met_iff check_2c9bd2872cb0_16 e
example : tests check_2c9bd2872cb0_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第二十五条（节选）　餐饮业和单位食堂产生的餐厨垃圾应当按照规定单独收集、存放，
明示办理依据核对
-/
def check_2c9bd2872cb0_25 : Rule :=
  ⟨"餐饮业和单位食堂产生的餐厨垃圾应当", false, "按照规定", "单独收集、存放", .rules, false⟩
theorem rule_2c9bd2872cb0_25 (e : Evidence) :
    review check_2c9bd2872cb0_25 e = .met ↔ observed check_2c9bd2872cb0_25 e :=
  met_iff check_2c9bd2872cb0_25 e
example : tests check_2c9bd2872cb0_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第七条（节选）　爱卫会各成员单位应当按照职责分工共同做好爱国卫生与健康促进工作，
明示办理依据核对
-/
def check_7a147b275d23_7 : Rule :=
  ⟨"爱卫会各成员单位应当", false, "按照职责分工", "共同做好爱国卫生与健康促进工作", .division, false⟩
theorem rule_7a147b275d23_7 (e : Evidence) :
    review check_7a147b275d23_7 e = .met ↔ observed check_7a147b275d23_7 e :=
  met_iff check_7a147b275d23_7 e
example : tests check_7a147b275d23_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
