import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十八条（节选）　市、县（市）区人民政府应当组织教育、公安机关交通管理、城市管理、住房和城乡建设等部门，
组织活动
-/
def check_5ddcb8b48d9d_18 : Rule := ⟨"市、县（市）区人民政府", .organize, "教育、公安机关交通管理、城市管理、住房和城乡建设等部门"⟩
theorem rule_5ddcb8b48d9d_18 (e : Evidence) :
    review check_5ddcb8b48d9d_18 e = .missing ↔ gap check_5ddcb8b48d9d_18 e :=
  gap_iff check_5ddcb8b48d9d_18 e
example : tests check_5ddcb8b48d9d_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第五条（节选）　市、县（市）区人民政府应当加强殡葬管理工作的领导，
加强工作
-/
def check_2973d5493536_5 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "殡葬管理工作的领导"⟩
theorem rule_2973d5493536_5 (e : Evidence) :
    review check_2973d5493536_5 e = .missing ↔ gap check_2973d5493536_5 e :=
  gap_iff check_2973d5493536_5 e
example : tests check_2973d5493536_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第六条（节选）　市、县（市）区人民政府应当加强节地生态安葬设施建设，
加强工作
-/
def check_2973d5493536_6 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "节地生态安葬设施建设"⟩
theorem rule_2973d5493536_6 (e : Evidence) :
    review check_2973d5493536_6 e = .missing ↔ gap check_2973d5493536_6 e :=
  gap_iff check_2973d5493536_6 e
example : tests check_2973d5493536_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十条（节选）　农业农村、商务、市场监督管理等部门应当加强对农产品产地、果蔬批发集贸市场和配送中心等管理，
加强工作
-/
def check_9309fe406a6e_20 : Rule := ⟨"农业农村、商务、市场监督管理等部门", .strengthen, "对农产品产地、果蔬批发集贸市场和配送中心等管理"⟩
theorem rule_9309fe406a6e_20 (e : Evidence) :
    review check_9309fe406a6e_20 e = .missing ↔ gap check_9309fe406a6e_20 e :=
  gap_iff check_9309fe406a6e_20 e
example : tests check_9309fe406a6e_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第三十七条（节选）　市、县（市）区人民政府应当组织交通运输、住房和城乡建设、公安机关交通管理、城市管理等部门，
组织活动
-/
def check_0e10219e9434_37 : Rule := ⟨"市、县（市）区人民政府", .organize, "交通运输、住房和城乡建设、公安机关交通管理、城市管理等部门"⟩
theorem rule_0e10219e9434_37 (e : Evidence) :
    review check_0e10219e9434_37 e = .missing ↔ gap check_0e10219e9434_37 e :=
  gap_iff check_0e10219e9434_37 e
example : tests check_0e10219e9434_37 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十四条（节选）　市、县（市）区人民政府农业农村主管部门应当加强对本行政区域内饲料、饲料添加剂生产、经营和使用的监督管理，
加强工作
-/
def check_52fbd9d273eb_24 : Rule := ⟨"市、县（市）区人民政府农业农村主管部门", .strengthen, "对本行政区域内饲料、饲料添加剂生产、经营和使用的监督管理"⟩
theorem rule_52fbd9d273eb_24 (e : Evidence) :
    review check_52fbd9d273eb_24 e = .missing ↔ gap check_52fbd9d273eb_24 e :=
  gap_iff check_52fbd9d273eb_24 e
example : tests check_52fbd9d273eb_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十八条（节选）　农业农村、生态环境等主管部门应当加强对村庄集中养殖工作的指导。
加强工作
-/
def check_52fbd9d273eb_28 : Rule := ⟨"农业农村、生态环境等主管部门", .strengthen, "对村庄集中养殖工作的指导"⟩
theorem rule_52fbd9d273eb_28 (e : Evidence) :
    review check_52fbd9d273eb_28 e = .missing ↔ gap check_52fbd9d273eb_28 e :=
  gap_iff check_52fbd9d273eb_28 e
example : tests check_52fbd9d273eb_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
