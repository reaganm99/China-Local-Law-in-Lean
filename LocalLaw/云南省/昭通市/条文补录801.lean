import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第七条（节选）　发展和改革、财政、自然资源和规划、教育体育、卫生健康等有关部门依照各自职责做好乡村清洁工作。
职责分工事项
-/
def check_27e85ef42534_7 : Rule := ⟨.allocated, "发展和改革、财政、自然资源和规划、教育体育、卫生健康等有关部门", "做好乡村清洁工作"⟩
theorem rule_27e85ef42534_7 (x : Record) :
    assess check_27e85ef42534_7 x = .missing ↔
      x.inScope check_27e85ef42534_7.office check_27e85ef42534_7.matter = .yes ∧
      allocation check_27e85ef42534_7 x = .yes ∧ x.performed check_27e85ef42534_7.office check_27e85ef42534_7.matter = .no :=
  missing_iff _ _
example : tests check_27e85ef42534_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第六条（节选）　发展改革、公安、财政、自然资源和规划、住房城乡建设、商务、审计、市场监管、金融监管等其他有关部门应当按照各自职责，协同做好养老服务工作。
职责分工事项
-/
def check_0acd04453aeb_6 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、住房城乡建设、商务、审计、市场监管、金融监管等其他有关部门", "协同做好养老服务工作"⟩
theorem rule_0acd04453aeb_6 (x : Record) :
    assess check_0acd04453aeb_6 x = .missing ↔
      x.inScope check_0acd04453aeb_6.office check_0acd04453aeb_6.matter = .yes ∧
      allocation check_0acd04453aeb_6 x = .yes ∧ x.performed check_0acd04453aeb_6.office check_0acd04453aeb_6.matter = .no :=
  missing_iff _ _
example : tests check_0acd04453aeb_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第六条（节选）　县（市、区）人民政府住房和城乡建设部门负责城市河道的建设、管理和保护。
直接负责事项
-/
def check_92702e30a3cb_6 : Rule := ⟨.direct, "县（市、区）人民政府住房和城乡建设部门", "城市河道的建设、管理和保护"⟩
theorem rule_92702e30a3cb_6 (x : Record) :
    assess check_92702e30a3cb_6 x = .missing ↔
      x.inScope check_92702e30a3cb_6.office check_92702e30a3cb_6.matter = .yes ∧
      allocation check_92702e30a3cb_6 x = .yes ∧ x.performed check_92702e30a3cb_6.office check_92702e30a3cb_6.matter = .no :=
  missing_iff _ _
example : tests check_92702e30a3cb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第四条（节选）　住房和城乡建设行政主管部门负责城市管理、协调工作。
直接负责事项
-/
def check_7e1e9b627027_4 : Rule := ⟨.direct, "住房和城乡建设行政主管部门", "城市管理、协调工作"⟩
theorem rule_7e1e9b627027_4 (x : Record) :
    assess check_7e1e9b627027_4 x = .missing ↔
      x.inScope check_7e1e9b627027_4.office check_7e1e9b627027_4.matter = .yes ∧
      allocation check_7e1e9b627027_4 x = .yes ∧ x.performed check_7e1e9b627027_4.office check_7e1e9b627027_4.matter = .no :=
  missing_iff _ _
example : tests check_7e1e9b627027_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第九条（节选）　交通运输主管部门负责交通工程建设、公路管养施工以及公路、港口、码头及车站的物料堆放和运输等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_fa9499f38c15_9 : Rule := ⟨.direct, "交通运输主管部门", "交通工程建设、公路管养施工以及公路、港口、码头及车站的物料堆放和运输等扬尘污染防治的监督管理工作"⟩
theorem rule_fa9499f38c15_9 (x : Record) :
    assess check_fa9499f38c15_9 x = .missing ↔
      x.inScope check_fa9499f38c15_9.office check_fa9499f38c15_9.matter = .yes ∧
      allocation check_fa9499f38c15_9 x = .yes ∧ x.performed check_fa9499f38c15_9.office check_fa9499f38c15_9.matter = .no :=
  missing_iff _ _
example : tests check_fa9499f38c15_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
