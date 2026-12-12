import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第六条（节选）　县（市）人民政府城市管理执法部门负责本级人民政府确定并公布的区域的城市市容管理和执法工作。
直接负责事项
-/
def check_61f000019b6e_6 : Rule := ⟨.direct, "县（市）人民政府城市管理执法部门", "本级人民政府确定并公布的区域的城市市容管理和执法工作"⟩
theorem rule_61f000019b6e_6 (x : Record) :
    assess check_61f000019b6e_6 x = .missing ↔
      x.inScope check_61f000019b6e_6.office check_61f000019b6e_6.matter = .yes ∧
      allocation check_61f000019b6e_6 x = .yes ∧ x.performed check_61f000019b6e_6.office check_61f000019b6e_6.matter = .no :=
  missing_iff _ _
example : tests check_61f000019b6e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第七条（节选）　市、区人民政府规划、建设、公安、国土资源、环境保护、房产管理、安全生产监督、市场监管等部门按照各自职责分工做好城市市容管理有关工作。
职责分工事项
-/
def check_61f000019b6e_7 : Rule := ⟨.allocated, "市、区人民政府规划、建设、公安、国土资源、环境保护、房产管理、安全生产监督、市场监管等部门", "做好城市市容管理有关工作"⟩
theorem rule_61f000019b6e_7 (x : Record) :
    assess check_61f000019b6e_7 x = .missing ↔
      x.inScope check_61f000019b6e_7.office check_61f000019b6e_7.matter = .yes ∧
      allocation check_61f000019b6e_7 x = .yes ∧ x.performed check_61f000019b6e_7.office check_61f000019b6e_7.matter = .no :=
  missing_iff _ _
example : tests check_61f000019b6e_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第四条（节选）　市、县（市）人民政府城市绿化主管部门负责本行政区域的城市绿化工作。
直接负责事项
-/
def check_f39c8fc309c3_4 : Rule := ⟨.direct, "市、县（市）人民政府城市绿化主管部门", "本行政区域的城市绿化工作"⟩
theorem rule_f39c8fc309c3_4 (x : Record) :
    assess check_f39c8fc309c3_4 x = .missing ↔
      x.inScope check_f39c8fc309c3_4.office check_f39c8fc309c3_4.matter = .yes ∧
      allocation check_f39c8fc309c3_4 x = .yes ∧ x.performed check_f39c8fc309c3_4.office check_f39c8fc309c3_4.matter = .no :=
  missing_iff _ _
example : tests check_f39c8fc309c3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四条（节选）　市、县（市）人民政府公安机关交通管理部门负责本行政区域内的城市道路通行安全管理工作。
直接负责事项
-/
def check_b8255bb92e67_4 : Rule := ⟨.direct, "市、县（市）人民政府公安机关交通管理部门", "本行政区域内的城市道路通行安全管理工作"⟩
theorem rule_b8255bb92e67_4 (x : Record) :
    assess check_b8255bb92e67_4 x = .missing ↔
      x.inScope check_b8255bb92e67_4.office check_b8255bb92e67_4.matter = .yes ∧
      allocation check_b8255bb92e67_4 x = .yes ∧ x.performed check_b8255bb92e67_4.office check_b8255bb92e67_4.matter = .no :=
  missing_iff _ _
example : tests check_b8255bb92e67_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第四条（节选）　市、县（市、区）人民政府（管委会）其他有关部门应当按照各自职责做好水利工程管理的有关工作。
职责分工事项
-/
def check_100dfc0d8cc8_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府（管委会）其他有关部门", "做好水利工程管理的有关工作"⟩
theorem rule_100dfc0d8cc8_4 (x : Record) :
    assess check_100dfc0d8cc8_4 x = .missing ↔
      x.inScope check_100dfc0d8cc8_4.office check_100dfc0d8cc8_4.matter = .yes ∧
      allocation check_100dfc0d8cc8_4 x = .yes ∧ x.performed check_100dfc0d8cc8_4.office check_100dfc0d8cc8_4.matter = .no :=
  missing_iff _ _
example : tests check_100dfc0d8cc8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第五条（节选）　市、县（市、区）人民政府（管委会）住房和城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_5bcb7bb5ae93_5 : Rule := ⟨.direct, "市、县（市、区）人民政府（管委会）住房和城乡建设主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_5bcb7bb5ae93_5 (x : Record) :
    assess check_5bcb7bb5ae93_5 x = .missing ↔
      x.inScope check_5bcb7bb5ae93_5.office check_5bcb7bb5ae93_5.matter = .yes ∧
      allocation check_5bcb7bb5ae93_5 x = .yes ∧ x.performed check_5bcb7bb5ae93_5.office check_5bcb7bb5ae93_5.matter = .no :=
  missing_iff _ _
example : tests check_5bcb7bb5ae93_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
