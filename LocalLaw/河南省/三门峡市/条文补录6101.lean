import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第四条（节选）　仰韶文化遗址的保护对象包括：（一）仰韶文化遗址的历史风貌和自然环境；（二）建筑基址、灰坑、道路、墓葬、窑址、作坊等遗迹；
列举前两项归类核对
-/
def check_249386732b22_4 : Rule :=
  ⟨"仰韶文化遗址的保护对象包括", .member, "仰韶文化遗址的历史风貌和自然环境", "建筑基址、灰坑、道路、墓葬、窑址、作坊等遗迹"⟩
theorem rule_249386732b22_4 (e : Evidence) (i : Position) :
    review check_249386732b22_4 e i = .listed ↔
    e.applies check_249386732b22_4 i (words check_249386732b22_4 i) = .yes ∧
    e.fact check_249386732b22_4 i (words check_249386732b22_4 i) = .yes :=
  positive_iff check_249386732b22_4 e i
example : tests check_249386732b22_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第二十一条（节选）　对下列电梯，电梯使用单位、维护保养单位应当增加日常巡查和维护保养频次，特种设备安全监督管理部门应当实施重点安全监督检查：（一）公众聚集场所以及重大活动场所的电梯；（二）发生困人事故或者多次发生故障的电梯；
列举前两项分别核对
-/
def check_15acfa3d6f96_21 : Rule :=
  ⟨"对下列电梯，电梯使用单位、维护保养单位应当增加日常巡查和维护保养频次，特种设备安全监督管理部门应当实施重点安全监督检查", .must, "公众聚集场所以及重大活动场所的电梯", "发生困人事故或者多次发生故障的电梯"⟩
theorem rule_15acfa3d6f96_21 (e : Evidence) (i : Position) :
    review check_15acfa3d6f96_21 e i = .fulfilled ↔
    e.applies check_15acfa3d6f96_21 i (words check_15acfa3d6f96_21 i) = .yes ∧
    e.fact check_15acfa3d6f96_21 i (words check_15acfa3d6f96_21 i) = .yes :=
  positive_iff check_15acfa3d6f96_21 e i
example : tests check_15acfa3d6f96_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第七条（节选）　依法设立的白天鹅及其栖息地管理机构负责具体的保护工作，主要职责是：（一）执行国家、省、市有关法律、法规，依法保护和管理白天鹅及其栖息地环境和资源；（二）制定并实施白天鹅及其栖息地保护的各项管理制度；
列举前两项归类核对
-/
def check_2667b19caf67_7 : Rule :=
  ⟨"依法设立的白天鹅及其栖息地管理机构负责具体的保护工作，主要职责是", .member, "执行国家、省、市有关法律、法规，依法保护和管理白天鹅及其栖息地环境和资源", "制定并实施白天鹅及其栖息地保护的各项管理制度"⟩
theorem rule_2667b19caf67_7 (e : Evidence) (i : Position) :
    review check_2667b19caf67_7 e i = .listed ↔
    e.applies check_2667b19caf67_7 i (words check_2667b19caf67_7 i) = .yes ∧
    e.fact check_2667b19caf67_7 i (words check_2667b19caf67_7 i) = .yes :=
  positive_iff check_2667b19caf67_7 e i
example : tests check_2667b19caf67_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
