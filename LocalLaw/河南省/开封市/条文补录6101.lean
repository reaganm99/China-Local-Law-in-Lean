import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第十四条（节选）　施工单位施工，应当采取下列扬尘污染防治措施：（一）建设项目开工前，在施工现场周边按照规范要求设置硬质围挡；（二）暂未开工的施工工地，对裸露地面进行覆盖；
列举前两项分别核对
-/
def check_c89daa6b24a1_14 : Rule :=
  ⟨"施工单位施工，应当采取下列扬尘污染防治措施", .must, "建设项目开工前，在施工现场周边按照规范要求设置硬质围挡", "暂未开工的施工工地，对裸露地面进行覆盖"⟩
theorem rule_c89daa6b24a1_14 (e : Evidence) (i : Position) :
    review check_c89daa6b24a1_14 e i = .fulfilled ↔
    e.applies check_c89daa6b24a1_14 i (words check_c89daa6b24a1_14 i) = .yes ∧
    e.fact check_c89daa6b24a1_14 i (words check_c89daa6b24a1_14 i) = .yes :=
  positive_iff check_c89daa6b24a1_14 e i
example : tests check_c89daa6b24a1_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十四条（节选）　堆放易产生扬尘的物料堆场、露天仓库等场所，应当采取下列扬尘污染防治措施：（一）堆场的场坪、路面进行硬化处理，场区出入口配备车辆冲洗设施，保持出场车辆干净；（二）物料堆放区域与通道隔离，及时清除散落的物料，保持物料堆放区域和通道整洁；
列举前两项分别核对
-/
def check_c89daa6b24a1_24 : Rule :=
  ⟨"堆放易产生扬尘的物料堆场、露天仓库等场所，应当采取下列扬尘污染防治措施", .must, "堆场的场坪、路面进行硬化处理，场区出入口配备车辆冲洗设施，保持出场车辆干净", "物料堆放区域与通道隔离，及时清除散落的物料，保持物料堆放区域和通道整洁"⟩
theorem rule_c89daa6b24a1_24 (e : Evidence) (i : Position) :
    review check_c89daa6b24a1_24 e i = .fulfilled ↔
    e.applies check_c89daa6b24a1_24 i (words check_c89daa6b24a1_24 i) = .yes ∧
    e.fact check_c89daa6b24a1_24 i (words check_c89daa6b24a1_24 i) = .yes :=
  positive_iff check_c89daa6b24a1_24 e i
example : tests check_c89daa6b24a1_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
