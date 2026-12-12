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

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当建立本辖区共享停车协商机制，组织、协调共享停车事宜。
乡镇和街道职责
-/
def check_baf0b35fe86c_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立本辖区共享停车协商机制，组织、协调共享停车事宜", false⟩
theorem rule_baf0b35fe86c_17 (xs : List Entry) :
    review check_baf0b35fe86c_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baf0b35fe86c_17 x :=
  witness _ _
example : tests check_baf0b35fe86c_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十一条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标识。
普遍禁止
-/
def check_1729a8f7a203_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标识", true⟩
theorem rule_1729a8f7a203_11 (xs : List Entry) :
    review check_1729a8f7a203_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1729a8f7a203_11 x :=
  witness _ _
example : tests check_1729a8f7a203_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十一条（节选）　任何单位和个人不得损毁古树名木标志、保护牌。
普遍禁止
-/
def check_e841f9f58b3b_11 : Rule := ⟨.publicActors, "任何单位和个人", "损毁古树名木标志、保护牌", true⟩
theorem rule_e841f9f58b3b_11 (xs : List Entry) :
    review check_e841f9f58b3b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e841f9f58b3b_11 x :=
  witness _ _
example : tests check_e841f9f58b3b_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三条（节选）　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
各级职责
-/
def check_a3a759068a4b_3 : Rule := ⟨.localLevels, "各级人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", false⟩
theorem rule_a3a759068a4b_3 (xs : List Entry) :
    review check_a3a759068a4b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3a759068a4b_3 x :=
  witness _ _
example : tests check_a3a759068a4b_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照各自职责，做好辖区内河渠保护的相关工作。
乡镇和街道职责
-/
def check_cb13cb02385b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责，做好辖区内河渠保护的相关工作", false⟩
theorem rule_cb13cb02385b_4 (xs : List Entry) :
    review check_cb13cb02385b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb13cb02385b_4 x :=
  witness _ _
example : tests check_cb13cb02385b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处应当安排专职或者兼职绿化管理人员，指导村民委员会、居民委员会共同做好城市绿化管理工作。
乡镇和街道职责
-/
def check_c00ed16539d1_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "安排专职或者兼职绿化管理人员，指导村民委员会、居民委员会共同做好城市绿化管理工作", false⟩
theorem rule_c00ed16539d1_31 (xs : List Entry) :
    review check_c00ed16539d1_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c00ed16539d1_31 x :=
  witness _ _
example : tests check_c00ed16539d1_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文节选
第九条（节选）　任何单位和个人不得损毁绿线标识或者擅自移动、破坏界桩。
普遍禁止
-/
def check_5c446d6390f4_9 : Rule := ⟨.publicActors, "任何单位和个人", "损毁绿线标识或者擅自移动、破坏界桩", true⟩
theorem rule_5c446d6390f4_9 (xs : List Entry) :
    review check_5c446d6390f4_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c446d6390f4_9 x :=
  witness _ _
example : tests check_5c446d6390f4_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当履行属地综合管理职责，依法盘活集体建设用地、闲置住宅等资源，协助做好民宿开办申请及登记，开展民宿日常安全管理、风貌管控以及矛盾纠纷化解等相关工作。
乡镇和街道职责
-/
def check_b15aa76890a7_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行属地综合管理职责，依法盘活集体建设用地、闲置住宅等资源，协助做好民宿开办申请及登记，开展民宿日常安全管理、风貌管控以及矛盾纠纷化解等相关工作", false⟩
theorem rule_b15aa76890a7_8 (xs : List Entry) :
    review check_b15aa76890a7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b15aa76890a7_8 x :=
  witness _ _
example : tests check_b15aa76890a7_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区村民、城市居民等有关人员的法制宣传教育工作。
乡镇和街道职责
-/
def check_745bc3093c10_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区村民、城市居民等有关人员的法制宣传教育工作", false⟩
theorem rule_745bc3093c10_15 (xs : List Entry) :
    review check_745bc3093c10_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_745bc3093c10_15 x :=
  witness _ _
example : tests check_745bc3093c10_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十七条（节选）　任何单位和个人不得擅自命名、挂牌县级以上湿地自然公园。
普遍禁止
-/
def check_feaebb307d06_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自命名、挂牌县级以上湿地自然公园", true⟩
theorem rule_feaebb307d06_17 (xs : List Entry) :
    review check_feaebb307d06_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_feaebb307d06_17 x :=
  witness _ _
example : tests check_feaebb307d06_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第十九条（节选）　任何单位和个人不得损毁、涂改、擅自移动湿地保护标志。
普遍禁止
-/
def check_feaebb307d06_19 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改、擅自移动湿地保护标志", true⟩
theorem rule_feaebb307d06_19 (xs : List Entry) :
    review check_feaebb307d06_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_feaebb307d06_19 x :=
  witness _ _
example : tests check_feaebb307d06_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第十九条（节选）　居民委员会、村民委员会应当根据自身特点，采取多种形式对居民、村民开展经常性的环境保护教育活动。
村居委员会职责
-/
def check_bc61a6a7e48a_19 : Rule := ⟨.committees, "居民委员会、村民委员会", "根据自身特点，采取多种形式对居民、村民开展经常性的环境保护教育活动", false⟩
theorem rule_bc61a6a7e48a_19 (xs : List Entry) :
    review check_bc61a6a7e48a_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc61a6a7e48a_19 x :=
  witness _ _
example : tests check_bc61a6a7e48a_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第二十九条（节选）　任何单位和个人不得指定用水单位购买、使用特定的节水设备、器具。
普遍禁止
-/
def check_e0e9044255aa_29 : Rule := ⟨.publicActors, "任何单位和个人", "指定用水单位购买、使用特定的节水设备、器具", true⟩
theorem rule_e0e9044255aa_29 (xs : List Entry) :
    review check_e0e9044255aa_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0e9044255aa_29 x :=
  witness _ _
example : tests check_e0e9044255aa_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第十二条（节选）　任何单位和个人不得损毁、涂改或者擅自移动保护区地理界标和警示标志。
普遍禁止
-/
def check_3cf0aa85e823_12 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动保护区地理界标和警示标志", true⟩
theorem rule_3cf0aa85e823_12 (xs : List Entry) :
    review check_3cf0aa85e823_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3cf0aa85e823_12 x :=
  witness _ _
example : tests check_3cf0aa85e823_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
