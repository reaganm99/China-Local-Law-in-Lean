import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第七条（节选）　城市管理执法部门负责流浪犬只捕捉、犬只收容、留检和影响公共场所市容的养犬行为管理工作。
直接负责事项
-/
def check_16ad97ea7912_7 : Rule := ⟨.direct, "城市管理执法部门", "流浪犬只捕捉、犬只收容、留检和影响公共场所市容的养犬行为管理工作"⟩
theorem rule_16ad97ea7912_7 (x : Record) :
    assess check_16ad97ea7912_7 x = .missing ↔
      x.inScope check_16ad97ea7912_7.office check_16ad97ea7912_7.matter = .yes ∧
      allocation check_16ad97ea7912_7 x = .yes ∧ x.performed check_16ad97ea7912_7.office check_16ad97ea7912_7.matter = .no :=
  missing_iff _ _
example : tests check_16ad97ea7912_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第八条（节选）　环境卫生主管部门负责影响公共场所环境卫生的养犬行为管理工作。
直接负责事项
-/
def check_16ad97ea7912_8 : Rule := ⟨.direct, "环境卫生主管部门", "影响公共场所环境卫生的养犬行为管理工作"⟩
theorem rule_16ad97ea7912_8 (x : Record) :
    assess check_16ad97ea7912_8 x = .missing ↔
      x.inScope check_16ad97ea7912_8.office check_16ad97ea7912_8.matter = .yes ∧
      allocation check_16ad97ea7912_8 x = .yes ∧ x.performed check_16ad97ea7912_8.office check_16ad97ea7912_8.matter = .no :=
  missing_iff _ _
example : tests check_16ad97ea7912_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第九条（节选）　农业农村部门负责犬只免疫和死亡犬只无害化处理等工作。
直接负责事项
-/
def check_16ad97ea7912_9 : Rule := ⟨.direct, "农业农村部门", "犬只免疫和死亡犬只无害化处理等工作"⟩
theorem rule_16ad97ea7912_9 (x : Record) :
    assess check_16ad97ea7912_9 x = .missing ↔
      x.inScope check_16ad97ea7912_9.office check_16ad97ea7912_9.matter = .yes ∧
      allocation check_16ad97ea7912_9 x = .yes ∧ x.performed check_16ad97ea7912_9.office check_16ad97ea7912_9.matter = .no :=
  missing_iff _ _
example : tests check_16ad97ea7912_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第五条（节选）　其他有关部门按照各自职责做好制止餐饮浪费相关工作。
职责分工事项
-/
def check_67362e82c276_5 : Rule := ⟨.allocated, "其他有关部门", "做好制止餐饮浪费相关工作"⟩
theorem rule_67362e82c276_5 (x : Record) :
    assess check_67362e82c276_5 x = .missing ↔
      x.inScope check_67362e82c276_5.office check_67362e82c276_5.matter = .yes ∧
      allocation check_67362e82c276_5 x = .yes ∧ x.performed check_67362e82c276_5.office check_67362e82c276_5.matter = .no :=
  missing_iff _ _
example : tests check_67362e82c276_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第四条（节选）　市人民政府相关部门应当按照各自职责，做好市容和环境卫生管理工作。
职责分工事项
-/
def check_67478a49b90c_4 : Rule := ⟨.allocated, "市人民政府相关部门", "做好市容和环境卫生管理工作"⟩
theorem rule_67478a49b90c_4 (x : Record) :
    assess check_67478a49b90c_4 x = .missing ↔
      x.inScope check_67478a49b90c_4.office check_67478a49b90c_4.matter = .yes ∧
      allocation check_67478a49b90c_4 x = .yes ∧ x.performed check_67478a49b90c_4.office check_67478a49b90c_4.matter = .no :=
  missing_iff _ _
example : tests check_67478a49b90c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第三十七条（节选）　街道办事处、镇人民政府负责组建物业管理委员会。
直接负责事项
-/
def check_7aabbf2f887c_37 : Rule := ⟨.direct, "街道办事处、镇人民政府", "组建物业管理委员会"⟩
theorem rule_7aabbf2f887c_37 (x : Record) :
    assess check_7aabbf2f887c_37 x = .missing ↔
      x.inScope check_7aabbf2f887c_37.office check_7aabbf2f887c_37.matter = .yes ∧
      allocation check_7aabbf2f887c_37 x = .yes ∧ x.performed check_7aabbf2f887c_37.office check_7aabbf2f887c_37.matter = .no :=
  missing_iff _ _
example : tests check_7aabbf2f887c_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第六条（节选）　发展和改革（价格）、财政、住建、文旅、自然资源、民政、民族宗教、生态环境、水务、公安、交通、城市管理执法等职能部门按照各自职责做好工作。
职责分工事项
-/
def check_15c215a38152_6 : Rule := ⟨.allocated, "发展和改革（价格）、财政、住建、文旅、自然资源、民政、民族宗教、生态环境、水务、公安、交通、城市管理执法等职能部门", "做好工作"⟩
theorem rule_15c215a38152_6 (x : Record) :
    assess check_15c215a38152_6 x = .missing ↔
      x.inScope check_15c215a38152_6.office check_15c215a38152_6.matter = .yes ∧
      allocation check_15c215a38152_6 x = .yes ∧ x.performed check_15c215a38152_6.office check_15c215a38152_6.matter = .no :=
  missing_iff _ _
example : tests check_15c215a38152_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
