import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第十三条（节选）　申请养犬登记，申请人应当按照下列规定到居住地的公安派出所办理：（一）单位申请养犬的，持单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只数量清单以及符合本条例第十一条规定条件的相关证明;（二）个人申请养犬的，携带犬只并且持养犬人身份证明、犬只免疫证明以及符合本条例第十二条规定条件的相关证明。
按共同前提逐项核对前两项归属
-/
def check_764cad82d8c7_13 : Rule :=
  ⟨"申请养犬登记，申请人应当按照下列规定到居住地的公安派出所办理", .member, "单位申请养犬的，持单位主体资格证明、单位法定代表人身份证明、犬只免疫证明、犬只数量清单以及符合本条例第十一条规定条件的相关证明", "个人申请养犬的，携带犬只并且持养犬人身份证明、犬只免疫证明以及符合本条例第十二条规定条件的相关证明"⟩
theorem rule_764cad82d8c7_13 (e : Evidence) (i : Position) :
    review check_764cad82d8c7_13 e i = .listed ↔
    e.applies check_764cad82d8c7_13 i (words check_764cad82d8c7_13 i) = .yes ∧
    e.fact check_764cad82d8c7_13 i (words check_764cad82d8c7_13 i) = .yes :=
  positive_iff check_764cad82d8c7_13 e i
example : tests check_764cad82d8c7_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第二十条（节选）　城市道路、公路、桥梁、管线等工程施工，除遵守本条例第十七条的规定外，还应当采取下列扬尘污染防治措施：（一）实施路面破碎、切割等作业时，应当采取洒水、喷淋等防尘措施或者使用配备防尘罩的设备；（二）采取分段作业的，及时进行土方回填，回填后的沟槽采取覆盖、洒水等防尘措施；开挖的土堆及时清运或覆盖，对暂不能回填的，采取覆盖等防尘措施；
按共同前提逐项核对前两项归属
-/
def check_3aa44e4adc25_20 : Rule :=
  ⟨"城市道路、公路、桥梁、管线等工程施工，除遵守本条例第十七条的规定外，还应当采取下列扬尘污染防治措施", .member, "实施路面破碎、切割等作业时，应当采取洒水、喷淋等防尘措施或者使用配备防尘罩的设备", "采取分段作业的，及时进行土方回填，回填后的沟槽采取覆盖、洒水等防尘措施；开挖的土堆及时清运或覆盖，对暂不能回填的，采取覆盖等防尘措施"⟩
theorem rule_3aa44e4adc25_20 (e : Evidence) (i : Position) :
    review check_3aa44e4adc25_20 e i = .listed ↔
    e.applies check_3aa44e4adc25_20 i (words check_3aa44e4adc25_20 i) = .yes ∧
    e.fact check_3aa44e4adc25_20 i (words check_3aa44e4adc25_20 i) = .yes :=
  positive_iff check_3aa44e4adc25_20 e i
example : tests check_3aa44e4adc25_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
