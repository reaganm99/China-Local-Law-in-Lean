import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十九条（节选）　市人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_c3732a083d8c_49 : Rule := ⟨.direct, "市人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_c3732a083d8c_49 (x : Record) :
    assess check_c3732a083d8c_49 x = .missing ↔
      x.inScope check_c3732a083d8c_49.office check_c3732a083d8c_49.matter = .yes ∧
      allocation check_c3732a083d8c_49 x = .yes ∧ x.performed check_c3732a083d8c_49.office check_c3732a083d8c_49.matter = .no :=
  missing_iff _ _
example : tests check_c3732a083d8c_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第五条（节选）　发展和改革、公安、民政、司法、财政、卫生健康、自然资源、林业和草原、市场监督管理、国防动员、城市综合执法等部门应当按照各自职责做好相关监督管理工作。
职责分工事项
-/
def check_a0ee6a018fa7_5 : Rule := ⟨.allocated, "发展和改革、公安、民政、司法、财政、卫生健康、自然资源、林业和草原、市场监督管理、国防动员、城市综合执法等部门", "做好相关监督管理工作"⟩
theorem rule_a0ee6a018fa7_5 (x : Record) :
    assess check_a0ee6a018fa7_5 x = .missing ↔
      x.inScope check_a0ee6a018fa7_5.office check_a0ee6a018fa7_5.matter = .yes ∧
      allocation check_a0ee6a018fa7_5 x = .yes ∧ x.performed check_a0ee6a018fa7_5.office check_a0ee6a018fa7_5.matter = .no :=
  missing_iff _ _
example : tests check_a0ee6a018fa7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第六条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门负责辖区城市建筑垃圾监督管理工作。
直接负责事项
-/
def check_331d1c6e4aec_6 : Rule := ⟨.direct, "市、县（市、区）人民政府住房和城乡建设主管部门", "辖区城市建筑垃圾监督管理工作"⟩
theorem rule_331d1c6e4aec_6 (x : Record) :
    assess check_331d1c6e4aec_6 x = .missing ↔
      x.inScope check_331d1c6e4aec_6.office check_331d1c6e4aec_6.matter = .yes ∧
      allocation check_331d1c6e4aec_6 x = .yes ∧ x.performed check_331d1c6e4aec_6.office check_331d1c6e4aec_6.matter = .no :=
  missing_iff _ _
example : tests check_331d1c6e4aec_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十八条（节选）　生态环境、住房和城乡建设、水务、农业农村、林业和草原、文物等部门按照各自职责，做好文明行为促进工作。
职责分工事项
-/
def check_59343dd7948c_28 : Rule := ⟨.allocated, "生态环境、住房和城乡建设、水务、农业农村、林业和草原、文物等部门", "做好文明行为促进工作"⟩
theorem rule_59343dd7948c_28 (x : Record) :
    assess check_59343dd7948c_28 x = .missing ↔
      x.inScope check_59343dd7948c_28.office check_59343dd7948c_28.matter = .yes ∧
      allocation check_59343dd7948c_28 x = .yes ∧ x.performed check_59343dd7948c_28.office check_59343dd7948c_28.matter = .no :=
  missing_iff _ _
example : tests check_59343dd7948c_28 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第六条（节选）　市、县（市、区）人民政府工业和信息化管理部门负责电动车生产企业及产品准入的监督管理。
直接负责事项
-/
def check_dd769864939c_6 : Rule := ⟨.direct, "市、县（市、区）人民政府工业和信息化管理部门", "电动车生产企业及产品准入的监督管理"⟩
theorem rule_dd769864939c_6 (x : Record) :
    assess check_dd769864939c_6 x = .missing ↔
      x.inScope check_dd769864939c_6.office check_dd769864939c_6.matter = .yes ∧
      allocation check_dd769864939c_6 x = .yes ∧ x.performed check_dd769864939c_6.office check_dd769864939c_6.matter = .no :=
  missing_iff _ _
example : tests check_dd769864939c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第七条（节选）　瓜州县文体广电和旅游、发展和改革、财政、公安、自然资源、住房和城乡建设、交通运输、林业和草原、生态环境等相关部门应当按照各自职责，做好锁阳城遗址保护、管理和利用的相关工作。
职责分工事项
-/
def check_a9636c9b0856_7 : Rule := ⟨.allocated, "瓜州县文体广电和旅游、发展和改革、财政、公安、自然资源、住房和城乡建设、交通运输、林业和草原、生态环境等相关部门", "做好锁阳城遗址保护、管理和利用的相关工作"⟩
theorem rule_a9636c9b0856_7 (x : Record) :
    assess check_a9636c9b0856_7 x = .missing ↔
      x.inScope check_a9636c9b0856_7.office check_a9636c9b0856_7.matter = .yes ∧
      allocation check_a9636c9b0856_7 x = .yes ∧ x.performed check_a9636c9b0856_7.office check_a9636c9b0856_7.matter = .no :=
  missing_iff _ _
example : tests check_a9636c9b0856_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
