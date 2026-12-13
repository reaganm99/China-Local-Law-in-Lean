import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第一百零一条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_691b26ad3739_101 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_691b26ad3739_101 (s : String) (ok : Bool) :
    route_691b26ad3739_101 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_691b26ad3739_101]
example : route_691b26ad3739_101 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_691b26ad3739_101 "郑州航空港经济综合实验区" false = none := by decide
example : route_691b26ad3739_101 "未列举对象" true = none := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第八十二条（节选）　郑州航空港经济综合实验区、济源产城融合示范区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_35f68b6191dd_82 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["郑州航空港经济综合实验区", "济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_35f68b6191dd_82 (s : String) (ok : Bool) :
    route_35f68b6191dd_82 s ok = some "参照设区的市执行" ↔ s ∈ ["郑州航空港经济综合实验区", "济源产城融合示范区"] ∧ ok = true := by
  simp [route_35f68b6191dd_82]
example : route_35f68b6191dd_82 "郑州航空港经济综合实验区" true = some "参照设区的市执行" := by decide
example : route_35f68b6191dd_82 "济源产城融合示范区" false = none := by decide
example : route_35f68b6191dd_82 "未列举对象" true = none := by decide

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第四十三条（节选）　家庭成员以外具有扶养、寄养、同居、监护等关系的共同生活的人之间实施暴力行为的，参照本条例规定执行。
非家庭成员共同生活关系的参照条件
-/
def reference_88c8522c2377_43 (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_88c8522c2377_43 (m s r v : Bool) :
    reference_88c8522c2377_43 m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_88c8522c2377_43, and_assoc]
example : reference_88c8522c2377_43 false true true true = true := rfl
example : reference_88c8522c2377_43 true true true true = false := rfl
example : reference_88c8522c2377_43 false false true true = false := rfl
example : reference_88c8522c2377_43 false true false true = false := rfl
example : reference_88c8522c2377_43 false true true false = false := rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六十八条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市适用本条例。
指定示范区按设区市参照执行
-/
def route_044d9136fc0b_68 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_044d9136fc0b_68 (s : String) (ok : Bool) :
    route_044d9136fc0b_68 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_044d9136fc0b_68]
example : route_044d9136fc0b_68 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_044d9136fc0b_68 "郑州航空港经济综合实验区" false = none := by decide
example : route_044d9136fc0b_68 "未列举对象" true = none := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第六十七条（节选）　济源产城融合示范区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_e299141fd178_67 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_e299141fd178_67 (s : String) (ok : Bool) :
    route_e299141fd178_67 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区"] ∧ ok = true := by
  simp [route_e299141fd178_67]
example : route_e299141fd178_67 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_e299141fd178_67 "济源产城融合示范区" false = none := by decide
example : route_e299141fd178_67 "未列举对象" true = none := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第七十三条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本办法。
指定示范区按设区市参照执行
-/
def route_c587b7d92cc5_73 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_c587b7d92cc5_73 (s : String) (ok : Bool) :
    route_c587b7d92cc5_73 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_c587b7d92cc5_73]
example : route_c587b7d92cc5_73 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_c587b7d92cc5_73 "郑州航空港经济综合实验区" false = none := by decide
example : route_c587b7d92cc5_73 "未列举对象" true = none := by decide

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第九十九条（节选）　济源产城融合示范区参照设区的市执行本办法。
指定示范区按设区市参照执行
-/
def route_4cc19201a494_99 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_4cc19201a494_99 (s : String) (ok : Bool) :
    route_4cc19201a494_99 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区"] ∧ ok = true := by
  simp [route_4cc19201a494_99]
example : route_4cc19201a494_99 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_4cc19201a494_99 "济源产城融合示范区" false = none := by decide
example : route_4cc19201a494_99 "未列举对象" true = none := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第六十条（节选）　济源产城融合示范区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_8c347c7af640_60 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_8c347c7af640_60 (s : String) (ok : Bool) :
    route_8c347c7af640_60 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区"] ∧ ok = true := by
  simp [route_8c347c7af640_60]
example : route_8c347c7af640_60 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_8c347c7af640_60 "济源产城融合示范区" false = none := by decide
example : route_8c347c7af640_60 "未列举对象" true = none := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第六十四条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_7e283fb819b8_64 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_7e283fb819b8_64 (s : String) (ok : Bool) :
    route_7e283fb819b8_64 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_7e283fb819b8_64]
example : route_7e283fb819b8_64 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_7e283fb819b8_64 "郑州航空港经济综合实验区" false = none := by decide
example : route_7e283fb819b8_64 "未列举对象" true = none := by decide

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十八条（节选）　济源产城融合示范区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_1674a4dea68b_68 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_1674a4dea68b_68 (s : String) (ok : Bool) :
    route_1674a4dea68b_68 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区"] ∧ ok = true := by
  simp [route_1674a4dea68b_68]
example : route_1674a4dea68b_68 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_1674a4dea68b_68 "济源产城融合示范区" false = none := by decide
example : route_1674a4dea68b_68 "未列举对象" true = none := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第四十二条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行。
指定示范区按设区市参照执行
-/
def route_f39e607db339_42 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_f39e607db339_42 (s : String) (ok : Bool) :
    route_f39e607db339_42 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_f39e607db339_42]
example : route_f39e607db339_42 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_f39e607db339_42 "郑州航空港经济综合实验区" false = none := by decide
example : route_f39e607db339_42 "未列举对象" true = none := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第四十五条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_72ee10df47e5_45 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_72ee10df47e5_45 (s : String) (ok : Bool) :
    route_72ee10df47e5_45 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_72ee10df47e5_45]
example : route_72ee10df47e5_45 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_72ee10df47e5_45 "郑州航空港经济综合实验区" false = none := by decide
example : route_72ee10df47e5_45 "未列举对象" true = none := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五十九条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_8d56befcd458_59 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_8d56befcd458_59 (s : String) (ok : Bool) :
    route_8d56befcd458_59 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_8d56befcd458_59]
example : route_8d56befcd458_59 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_8d56befcd458_59 "郑州航空港经济综合实验区" false = none := by decide
example : route_8d56befcd458_59 "未列举对象" true = none := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第五十七条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_1132a22bf4fd_57 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_1132a22bf4fd_57 (s : String) (ok : Bool) :
    route_1132a22bf4fd_57 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_1132a22bf4fd_57]
example : route_1132a22bf4fd_57 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_1132a22bf4fd_57 "郑州航空港经济综合实验区" false = none := by decide
example : route_1132a22bf4fd_57 "未列举对象" true = none := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五十七条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_f4d2cdaac189_57 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_f4d2cdaac189_57 (s : String) (ok : Bool) :
    route_f4d2cdaac189_57 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_f4d2cdaac189_57]
example : route_f4d2cdaac189_57 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_f4d2cdaac189_57 "郑州航空港经济综合实验区" false = none := by decide
example : route_f4d2cdaac189_57 "未列举对象" true = none := by decide

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第六十四条（节选）　济源产城融合示范区、郑州航空港经济综合实验区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_0ff8642d12ef_64 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_0ff8642d12ef_64 (s : String) (ok : Bool) :
    route_0ff8642d12ef_64 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区", "郑州航空港经济综合实验区"] ∧ ok = true := by
  simp [route_0ff8642d12ef_64]
example : route_0ff8642d12ef_64 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_0ff8642d12ef_64 "郑州航空港经济综合实验区" false = none := by decide
example : route_0ff8642d12ef_64 "未列举对象" true = none := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十条（节选）　定线旅游客运按照班车客运管理，非定线旅游客运按照包车客运管理。
两类旅游客运的分别管理
-/
def manage_aaf8dcfed04b_20 (tourism fixedRoute : Bool) : Option String :=
  if tourism then some (if fixedRoute then "班车客运" else "包车客运") else none
theorem rule_aaf8dcfed04b_20 (tourism fixedRoute : Bool) :
    manage_aaf8dcfed04b_20 tourism fixedRoute = some "班车客运" ↔ tourism = true ∧ fixedRoute = true := by
  cases tourism <;> cases fixedRoute <;> decide
example : manage_aaf8dcfed04b_20 true true = some "班车客运" := rfl
example : manage_aaf8dcfed04b_20 true false = some "包车客运" := rfl
example : manage_aaf8dcfed04b_20 false false = none := rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第六十八条（节选）　郑州航空港经济综合实验区、济源产城融合示范区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_aaf8dcfed04b_68 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["郑州航空港经济综合实验区", "济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_aaf8dcfed04b_68 (s : String) (ok : Bool) :
    route_aaf8dcfed04b_68 s ok = some "参照设区的市执行" ↔ s ∈ ["郑州航空港经济综合实验区", "济源产城融合示范区"] ∧ ok = true := by
  simp [route_aaf8dcfed04b_68]
example : route_aaf8dcfed04b_68 "郑州航空港经济综合实验区" true = some "参照设区的市执行" := by decide
example : route_aaf8dcfed04b_68 "济源产城融合示范区" false = none := by decide
example : route_aaf8dcfed04b_68 "未列举对象" true = none := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五十七条（节选）　济源产城融合示范区参照设区的市执行本条例。
指定示范区按设区市参照执行
-/
def route_36a9e4726305_57 (district : String) (matterCovered : Bool) : Option String :=
  if district ∈ ["济源产城融合示范区"] ∧ matterCovered = true then some "参照设区的市执行" else none
theorem rule_36a9e4726305_57 (s : String) (ok : Bool) :
    route_36a9e4726305_57 s ok = some "参照设区的市执行" ↔ s ∈ ["济源产城融合示范区"] ∧ ok = true := by
  simp [route_36a9e4726305_57]
example : route_36a9e4726305_57 "济源产城融合示范区" true = some "参照设区的市执行" := by decide
example : route_36a9e4726305_57 "济源产城融合示范区" false = none := by decide
example : route_36a9e4726305_57 "未列举对象" true = none := by decide

end LocalLaw.Supplement
