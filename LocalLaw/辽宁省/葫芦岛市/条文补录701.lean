import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第十七条（节选）　任何单位和个人不得擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志。
普遍禁止
-/
def check_f36863c622a0_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示识别标志", true⟩
theorem rule_f36863c622a0_17 (xs : List Entry) :
    review check_f36863c622a0_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f36863c622a0_17 x :=
  witness _ _
example : tests check_f36863c622a0_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十九条（节选）　任何单位和个人不得擅自在公共场所散发、悬挂宣传品和广告。
普遍禁止
-/
def check_91534527b6ac_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在公共场所散发、悬挂宣传品和广告", true⟩
theorem rule_91534527b6ac_19 (xs : List Entry) :
    review check_91534527b6ac_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91534527b6ac_19 x :=
  witness _ _
example : tests check_91534527b6ac_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十八条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_91534527b6ac_28 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_91534527b6ac_28 (xs : List Entry) :
    review check_91534527b6ac_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91534527b6ac_28 x :=
  witness _ _
example : tests check_91534527b6ac_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十一条（节选）　任何单位和个人应当按照环境卫生主管部门划定的责任区域和规定的时限完成除雪任务。
普遍义务
-/
def check_91534527b6ac_31 : Rule := ⟨.publicActors, "任何单位和个人", "按照环境卫生主管部门划定的责任区域和规定的时限完成除雪任务", false⟩
theorem rule_91534527b6ac_31 (xs : List Entry) :
    review check_91534527b6ac_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91534527b6ac_31 x :=
  witness _ _
example : tests check_91534527b6ac_31 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照市、县（市）区精神文明建设指导委员会的要求，推进本辖区文明行为促进工作的具体落实。
乡镇和街道职责
-/
def check_23b6aaa64ac6_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市、县（市）区精神文明建设指导委员会的要求，推进本辖区文明行为促进工作的具体落实", false⟩
theorem rule_23b6aaa64ac6_6 (xs : List Entry) :
    review check_23b6aaa64ac6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23b6aaa64ac6_6 x :=
  witness _ _
example : tests check_23b6aaa64ac6_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关行政管理部门做好本辖区内的机动车停车管理工作，指导村（居）民委员会、业主大会、业主委员会开展机动车停车自治。
乡镇和街道职责
-/
def check_5ddcb8b48d9d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关行政管理部门做好本辖区内的机动车停车管理工作，指导村（居）民委员会、业主大会、业主委员会开展机动车停车自治", false⟩
theorem rule_5ddcb8b48d9d_5 (xs : List Entry) :
    review check_5ddcb8b48d9d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ddcb8b48d9d_5 x :=
  witness _ _
example : tests check_5ddcb8b48d9d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好海绵城市建设管理相关工作。
乡镇和街道职责
-/
def check_a7647e004743_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好海绵城市建设管理相关工作", false⟩
theorem rule_a7647e004743_5 (xs : List Entry) :
    review check_a7647e004743_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7647e004743_5 x :=
  witness _ _
example : tests check_a7647e004743_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第二十五条（节选）　乡镇人民政府和街道办事处应当按照职责加强海洋渔业安全生产管理，落实海洋渔业安全生产管理制度。
乡镇和街道职责
-/
def check_2a5e490a7b2b_25 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "按照职责加强海洋渔业安全生产管理，落实海洋渔业安全生产管理制度", false⟩
theorem rule_2a5e490a7b2b_25 (xs : List Entry) :
    review check_2a5e490a7b2b_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a5e490a7b2b_25 x :=
  witness _ _
example : tests check_2a5e490a7b2b_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照规定做好本辖区内生活垃圾分类日常管理的具体落实工作。
乡镇和街道职责
-/
def check_9309fe406a6e_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定做好本辖区内生活垃圾分类日常管理的具体落实工作", false⟩
theorem rule_9309fe406a6e_6 (xs : List Entry) :
    review check_9309fe406a6e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9309fe406a6e_6 x :=
  witness _ _
example : tests check_9309fe406a6e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第八条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处做好生活垃圾分类的宣传、动员和指导工作，将生活垃圾分类要求纳入居民公约、村规民约，组织、动员和督促居民、村民开展生活垃圾减量与分类投放工作。
村居委员会职责
-/
def check_9309fe406a6e_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处做好生活垃圾分类的宣传、动员和指导工作，将生活垃圾分类要求纳入居民公约、村规民约，组织、动员和督促居民、村民开展生活垃圾减量与分类投放工作", false⟩
theorem rule_9309fe406a6e_8 (xs : List Entry) :
    review check_9309fe406a6e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9309fe406a6e_8 x :=
  witness _ _
example : tests check_9309fe406a6e_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十四条（节选）　任何单位和个人都应当采取有效措施，减少生活垃圾的产生量，促进生活垃圾的综合利用，降低生活垃圾的危害性。
普遍义务
-/
def check_9309fe406a6e_14 : Rule := ⟨.publicActors, "任何单位和个人都", "采取有效措施，减少生活垃圾的产生量，促进生活垃圾的综合利用，降低生活垃圾的危害性", false⟩
theorem rule_9309fe406a6e_14 (xs : List Entry) :
    review check_9309fe406a6e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9309fe406a6e_14 x :=
  witness _ _
example : tests check_9309fe406a6e_14 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十七条（节选）　县级以上地方人民政府商务、邮政管理等有关部门应当加强监督管理。
县级以上职责
-/
def check_9309fe406a6e_17 : Rule := ⟨.countyUp, "县级以上地方人民政府商务、邮政管理等有关部门", "加强监督管理", false⟩
theorem rule_9309fe406a6e_17 (xs : List Entry) :
    review check_9309fe406a6e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9309fe406a6e_17 x :=
  witness _ _
example : tests check_9309fe406a6e_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第三十一条（节选）　任何单位和个人不得违反规定任意处置生活垃圾。
普遍禁止
-/
def check_9309fe406a6e_31 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定任意处置生活垃圾", true⟩
theorem rule_9309fe406a6e_31 (xs : List Entry) :
    review check_9309fe406a6e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9309fe406a6e_31 x :=
  witness _ _
example : tests check_9309fe406a6e_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当组织落实辖区内电动自行车安全宣传教育等工作，协助有关部门落实交通安全和消防安全责任。
乡镇和街道职责
-/
def check_0e10219e9434_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织落实辖区内电动自行车安全宣传教育等工作，协助有关部门落实交通安全和消防安全责任", false⟩
theorem rule_0e10219e9434_5 (xs : List Entry) :
    review check_0e10219e9434_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e10219e9434_5 x :=
  witness _ _
example : tests check_0e10219e9434_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当协助生态环境、农业农村主管部门以及其他有关部门做好本区域内畜禽养殖污染防治工作。
乡镇和街道职责
-/
def check_52fbd9d273eb_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "协助生态环境、农业农村主管部门以及其他有关部门做好本区域内畜禽养殖污染防治工作", false⟩
theorem rule_52fbd9d273eb_4 (xs : List Entry) :
    review check_52fbd9d273eb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52fbd9d273eb_4 x :=
  witness _ _
example : tests check_52fbd9d273eb_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当调查核实所辖区域内畜禽养殖场所的地址、畜禽数量、污染防治措施等信息，并建立相应管理档案。
乡镇和街道职责
-/
def check_52fbd9d273eb_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "调查核实所辖区域内畜禽养殖场所的地址、畜禽数量、污染防治措施等信息，并建立相应管理档案", false⟩
theorem rule_52fbd9d273eb_19 (xs : List Entry) :
    review check_52fbd9d273eb_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52fbd9d273eb_19 x :=
  witness _ _
example : tests check_52fbd9d273eb_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《葫芦岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当根据法律、法规的规定和上级人民政府的要求，开展饮用水水源保护工作。
乡镇和街道职责
-/
def check_b237cb2ebe48_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据法律、法规的规定和上级人民政府的要求，开展饮用水水源保护工作", false⟩
theorem rule_b237cb2ebe48_3 (xs : List Entry) :
    review check_b237cb2ebe48_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b237cb2ebe48_3 x :=
  witness _ _
example : tests check_b237cb2ebe48_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
