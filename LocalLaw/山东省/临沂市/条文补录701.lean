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

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当发挥基层统筹协调作用，整合辖区资源，及时办理相关诉求。
乡镇和街道职责
-/
def check_40881c0ebe39_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "发挥基层统筹协调作用，整合辖区资源，及时办理相关诉求", false⟩
theorem rule_40881c0ebe39_26 (xs : List Entry) :
    review check_40881c0ebe39_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40881c0ebe39_26 x :=
  witness _ _
example : tests check_40881c0ebe39_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第二十七条（节选）　村民委员会、居民委员会应当建立健全工作机制，沟通协调，凝聚共识，协助承办单位处理村（社区）范围内的矛盾纠纷，解决公共事务等方面的诉求。
村居委员会职责
-/
def check_40881c0ebe39_27 : Rule := ⟨.committees, "村民委员会、居民委员会", "建立健全工作机制，沟通协调，凝聚共识，协助承办单位处理村（社区）范围内的矛盾纠纷，解决公共事务等方面的诉求", false⟩
theorem rule_40881c0ebe39_27 (xs : List Entry) :
    review check_40881c0ebe39_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40881c0ebe39_27 x :=
  witness _ _
example : tests check_40881c0ebe39_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当围绕区域内诉求反映集中的问题，组织村（居）民、企业、事业单位、社会组织等，运用民主协商机制，推动基层社会主动治理。
乡镇和街道职责
-/
def check_40881c0ebe39_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "围绕区域内诉求反映集中的问题，组织村（居）民、企业、事业单位、社会组织等，运用民主协商机制，推动基层社会主动治理", false⟩
theorem rule_40881c0ebe39_37 (xs : List Entry) :
    review check_40881c0ebe39_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40881c0ebe39_37 x :=
  witness _ _
example : tests check_40881c0ebe39_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十八条（节选）　村民委员会、居民委员会应当积极履行基层自治职能，创新工作方法，发挥议事会、业主委员会等的作用，及时了解、反映村（居）民需求，组织村（居）民参与社会治理。
村居委员会职责
-/
def check_40881c0ebe39_38 : Rule := ⟨.committees, "村民委员会、居民委员会", "积极履行基层自治职能，创新工作方法，发挥议事会、业主委员会等的作用，及时了解、反映村（居）民需求，组织村（居）民参与社会治理", false⟩
theorem rule_40881c0ebe39_38 (xs : List Entry) :
    review check_40881c0ebe39_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40881c0ebe39_38 x :=
  witness _ _
example : tests check_40881c0ebe39_38 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十条（节选）　各级人民政府应当完善投资项目服务推进机制，强化跟踪服务，为市场主体提供全流程服务保障。
各级职责
-/
def check_4042fff46363_10 : Rule := ⟨.localLevels, "各级人民政府", "完善投资项目服务推进机制，强化跟踪服务，为市场主体提供全流程服务保障", false⟩
theorem rule_4042fff46363_10 (xs : List Entry) :
    review check_4042fff46363_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4042fff46363_10 x :=
  witness _ _
example : tests check_4042fff46363_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三十二条（节选）　乡镇人民政府和街道办事处应当健全完善便民服务中心，并根据实际情况在社区（村）设立便民服务站。
乡镇和街道职责
-/
def check_4042fff46363_32 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "健全完善便民服务中心，并根据实际情况在社区（村）设立便民服务站", false⟩
theorem rule_4042fff46363_32 (xs : List Entry) :
    review check_4042fff46363_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4042fff46363_32 x :=
  witness _ _
example : tests check_4042fff46363_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十四条（节选）　各级人民政府应当深入推进公共资源交易全流程电子化，优化交易流程和服务，降低市场主体交易成本。
各级职责
-/
def check_4042fff46363_44 : Rule := ⟨.localLevels, "各级人民政府", "深入推进公共资源交易全流程电子化，优化交易流程和服务，降低市场主体交易成本", false⟩
theorem rule_4042fff46363_44 (xs : List Entry) :
    review check_4042fff46363_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4042fff46363_44 x :=
  witness _ _
example : tests check_4042fff46363_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第六十二条（节选）　各级人民政府和有关部门应当加强对红色文化资源和非物质文化遗产的保护和利用，丰富文化产品和服务，打造特色鲜明的革命老区城市品牌。
各级职责
-/
def check_4042fff46363_62 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "加强对红色文化资源和非物质文化遗产的保护和利用，丰富文化产品和服务，打造特色鲜明的革命老区城市品牌", false⟩
theorem rule_4042fff46363_62 (xs : List Entry) :
    review check_4042fff46363_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4042fff46363_62 x :=
  witness _ _
example : tests check_4042fff46363_62 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当做好本辖区内健康乡村的有关工作。
乡镇和街道职责
-/
def check_a2182ab675fe_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内健康乡村的有关工作", false⟩
theorem rule_a2182ab675fe_6 (xs : List Entry) :
    review check_a2182ab675fe_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2182ab675fe_6 x :=
  witness _ _
example : tests check_a2182ab675fe_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当依托相关机构设立心理健康咨询服务站，为村民提供心理健康教育、心理评估和心理咨询服务，维护和增进村民心理健康。
乡镇和街道职责
-/
def check_a2182ab675fe_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托相关机构设立心理健康咨询服务站，为村民提供心理健康教育、心理评估和心理咨询服务，维护和增进村民心理健康", false⟩
theorem rule_a2182ab675fe_26 (xs : List Entry) :
    review check_a2182ab675fe_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2182ab675fe_26 x :=
  witness _ _
example : tests check_a2182ab675fe_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当按照规范化标准，根据服务人口、地理交通等情况，在村居合理规划设置村卫生室，为村民提供基本医疗服务和基本公共卫生服务。
乡镇和街道职责
-/
def check_a2182ab675fe_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规范化标准，根据服务人口、地理交通等情况，在村居合理规划设置村卫生室，为村民提供基本医疗服务和基本公共卫生服务", false⟩
theorem rule_a2182ab675fe_31 (xs : List Entry) :
    review check_a2182ab675fe_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2182ab675fe_31 x :=
  witness _ _
example : tests check_a2182ab675fe_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五十三条（节选）　乡镇人民政府、街道办事处应当利用各种宣传舆论阵地，开展富有乡土气息、群众喜闻乐见的健康宣传活动，将健康教育融入村民日常生活。
乡镇和街道职责
-/
def check_a2182ab675fe_53 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "利用各种宣传舆论阵地，开展富有乡土气息、群众喜闻乐见的健康宣传活动，将健康教育融入村民日常生活", false⟩
theorem rule_a2182ab675fe_53 (xs : List Entry) :
    review check_a2182ab675fe_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2182ab675fe_53 x :=
  witness _ _
example : tests check_a2182ab675fe_53 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六条（节选）　居民委员会、村民委员会应当发挥基层群众性自治组织的功能和优势，做好老年人服务保障工作。
村居委员会职责
-/
def check_dfa819ccc36d_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥基层群众性自治组织的功能和优势，做好老年人服务保障工作", false⟩
theorem rule_dfa819ccc36d_6 (xs : List Entry) :
    review check_dfa819ccc36d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfa819ccc36d_6 x :=
  witness _ _
example : tests check_dfa819ccc36d_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当配合相关部门整合社会资源，推进街道综合养老服务中心和乡镇区域性综合养老服务中心建设，逐步完善全托、日托、上门服务、对下指导等养老服务功能，扩大养老服务覆盖面。
乡镇和街道职责
-/
def check_dfa819ccc36d_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合相关部门整合社会资源，推进街道综合养老服务中心和乡镇区域性综合养老服务中心建设，逐步完善全托、日托、上门服务、对下指导等养老服务功能，扩大养老服务覆盖面", false⟩
theorem rule_dfa819ccc36d_24 (xs : List Entry) :
    review check_dfa819ccc36d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfa819ccc36d_24 x :=
  witness _ _
example : tests check_dfa819ccc36d_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十条（节选）　乡镇人民政府、街道办事处应当引导居民委员会、村民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等发展互助养老服务。
乡镇和街道职责
-/
def check_dfa819ccc36d_30 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "引导居民委员会、村民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等发展互助养老服务", false⟩
theorem rule_dfa819ccc36d_30 (xs : List Entry) :
    review check_dfa819ccc36d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfa819ccc36d_30 x :=
  witness _ _
example : tests check_dfa819ccc36d_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当依法做好城乡规划的相关工作。
乡镇和街道职责
-/
def check_d85671a16a8c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "依法做好城乡规划的相关工作", false⟩
theorem rule_d85671a16a8c_4 (xs : List Entry) :
    review check_d85671a16a8c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d85671a16a8c_4 x :=
  witness _ _
example : tests check_d85671a16a8c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照工作职责组织落实本辖区城镇容貌和环境卫生管理工作。
乡镇和街道职责
-/
def check_0321c164980a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照工作职责组织落实本辖区城镇容貌和环境卫生管理工作", false⟩
theorem rule_0321c164980a_5 (xs : List Entry) :
    review check_0321c164980a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0321c164980a_5 x :=
  witness _ _
example : tests check_0321c164980a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当做好本辖区内文明乡村有关工作。
乡镇和街道职责
-/
def check_5697bfb4a235_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内文明乡村有关工作", false⟩
theorem rule_5697bfb4a235_7 (xs : List Entry) :
    review check_5697bfb4a235_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5697bfb4a235_7 x :=
  witness _ _
example : tests check_5697bfb4a235_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处应当指导村民委员会在村务公开栏、公共活动场所等显著位置，宣传公示本村践行社会公德、职业道德、家庭美德、个人品德的典型事迹。
乡镇和街道职责
-/
def check_5697bfb4a235_36 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会在村务公开栏、公共活动场所等显著位置，宣传公示本村践行社会公德、职业道德、家庭美德、个人品德的典型事迹", false⟩
theorem rule_5697bfb4a235_36 (xs : List Entry) :
    review check_5697bfb4a235_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5697bfb4a235_36 x :=
  witness _ _
example : tests check_5697bfb4a235_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第四十八条（节选）　乡镇人民政府、街道办事处应当加强对村规民约工作落实情况的督促检查。
乡镇和街道职责
-/
def check_5697bfb4a235_48 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对村规民约工作落实情况的督促检查", false⟩
theorem rule_5697bfb4a235_48 (xs : List Entry) :
    review check_5697bfb4a235_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5697bfb4a235_48 x :=
  witness _ _
example : tests check_5697bfb4a235_48 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第五条（节选）　村（居）民委员会应当加强对文明行为的宣传和引导，积极做好文明行为促进工作。
村居委员会职责
-/
def check_73eaa93fea6d_5 : Rule := ⟨.committees, "村（居）民委员会", "加强对文明行为的宣传和引导，积极做好文明行为促进工作", false⟩
theorem rule_73eaa93fea6d_5 (xs : List Entry) :
    review check_73eaa93fea6d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73eaa93fea6d_5 x :=
  witness _ _
example : tests check_73eaa93fea6d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作作为基层精神文明建设的工作内容。
乡镇和街道职责
-/
def check_73eaa93fea6d_36 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作作为基层精神文明建设的工作内容", false⟩
theorem rule_73eaa93fea6d_36 (xs : List Entry) :
    review check_73eaa93fea6d_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73eaa93fea6d_36 x :=
  witness _ _
example : tests check_73eaa93fea6d_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照工作职责做好法治乡村建设相关工作。
乡镇和街道职责
-/
def check_a625f311ba97_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照工作职责做好法治乡村建设相关工作", false⟩
theorem rule_a625f311ba97_5 (xs : List Entry) :
    review check_a625f311ba97_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a625f311ba97_5 x :=
  witness _ _
example : tests check_a625f311ba97_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当对村民委员会成员、村务监督委员会成员、人民调解委员会成员、村民小组组长、人民调解员和网格员等相关人员进行法律知识培训，每年至少组织辖区内村民委员会成员进行一次法律知识集中学习。
乡镇和街道职责
-/
def check_a625f311ba97_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对村民委员会成员、村务监督委员会成员、人民调解委员会成员、村民小组组长、人民调解员和网格员等相关人员进行法律知识培训，每年至少组织辖区内村民委员会成员进行一次法律知识集中学习", false⟩
theorem rule_a625f311ba97_11 (xs : List Entry) :
    review check_a625f311ba97_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a625f311ba97_11 x :=
  witness _ _
example : tests check_a625f311ba97_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当指导村民委员会建设和完善法治主题公园、法治广场、法治长廊等法治宣传教育场所，在党群服务中心、新时代文明实践中心建设中体现法治元素。
乡镇和街道职责
-/
def check_a625f311ba97_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导村民委员会建设和完善法治主题公园、法治广场、法治长廊等法治宣传教育场所，在党群服务中心、新时代文明实践中心建设中体现法治元素", false⟩
theorem rule_a625f311ba97_12 (xs : List Entry) :
    review check_a625f311ba97_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a625f311ba97_12 x :=
  witness _ _
example : tests check_a625f311ba97_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十四条（节选）　各级人民政府应当拓展选聘途径，采取政府购买服务等形式，发展专职人民调解员队伍，推行人民调解网格化管理，提高矛盾纠纷化解效能。
各级职责
-/
def check_a625f311ba97_24 : Rule := ⟨.localLevels, "各级人民政府", "拓展选聘途径，采取政府购买服务等形式，发展专职人民调解员队伍，推行人民调解网格化管理，提高矛盾纠纷化解效能", false⟩
theorem rule_a625f311ba97_24 (xs : List Entry) :
    review check_a625f311ba97_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a625f311ba97_24 x :=
  witness _ _
example : tests check_a625f311ba97_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四十条（节选）　乡镇人民政府、街道办事处应当加强基层法治机构建设，建立完善合法性审查工作机制，将合法性审查作为作出重大行政决策、制定规范性文件、签订合同协议、处理涉法事务的重要程序。
乡镇和街道职责
-/
def check_a625f311ba97_40 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强基层法治机构建设，建立完善合法性审查工作机制，将合法性审查作为作出重大行政决策、制定规范性文件、签订合同协议、处理涉法事务的重要程序", false⟩
theorem rule_a625f311ba97_40 (xs : List Entry) :
    review check_a625f311ba97_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a625f311ba97_40 x :=
  witness _ _
example : tests check_a625f311ba97_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文节选
第十三条（节选）　村民委员会、居民委员会应当配合有关部门、单位做好烟花爆竹燃放管理的有关工作，引导移风易俗和依法、文明、安全燃放烟花爆竹，并对违法燃放烟花爆竹的行为进行劝阻。
村居委员会职责
-/
def check_6699d9b01e21_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合有关部门、单位做好烟花爆竹燃放管理的有关工作，引导移风易俗和依法、文明、安全燃放烟花爆竹，并对违法燃放烟花爆竹的行为进行劝阻", false⟩
theorem rule_6699d9b01e21_13 (xs : List Entry) :
    review check_6699d9b01e21_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6699d9b01e21_13 x :=
  witness _ _
example : tests check_6699d9b01e21_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第三十条（节选）　任何单位和个人不得要求献血者证明其所献血液的安全性。
普遍禁止
-/
def check_ac1a5c626e46_30 : Rule := ⟨.publicActors, "任何单位和个人", "要求献血者证明其所献血液的安全性", true⟩
theorem rule_ac1a5c626e46_30 (xs : List Entry) :
    review check_ac1a5c626e46_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac1a5c626e46_30 x :=
  witness _ _
example : tests check_ac1a5c626e46_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内的电力相关工作。
乡镇和街道职责
-/
def check_a47a0798b4f2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内的电力相关工作", false⟩
theorem rule_a47a0798b4f2_4 (xs : List Entry) :
    review check_a47a0798b4f2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a47a0798b4f2_4 x :=
  witness _ _
example : tests check_a47a0798b4f2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当加强电梯安全工作，将电梯安全纳入安全生产检查范围，协助有关部门做好电梯安全监督管理相关工作。
乡镇和街道职责
-/
def check_43edd8188fe4_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强电梯安全工作，将电梯安全纳入安全生产检查范围，协助有关部门做好电梯安全监督管理相关工作", false⟩
theorem rule_43edd8188fe4_4 (xs : List Entry) :
    review check_43edd8188fe4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43edd8188fe4_4 x :=
  witness _ _
example : tests check_43edd8188fe4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内红色文化保护与传承有关工作。
乡镇和街道职责
-/
def check_8f262eb76525_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内红色文化保护与传承有关工作", false⟩
theorem rule_8f262eb76525_6 (xs : List Entry) :
    review check_8f262eb76525_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f262eb76525_6 x :=
  witness _ _
example : tests check_8f262eb76525_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当健全农村建筑风貌管控引导机制，为村民建房提供技术指导和服务。
乡镇和街道职责
-/
def check_43f16a4da418_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "健全农村建筑风貌管控引导机制，为村民建房提供技术指导和服务", false⟩
theorem rule_43f16a4da418_12 (xs : List Entry) :
    review check_43f16a4da418_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f16a4da418_12 x :=
  witness _ _
example : tests check_43f16a4da418_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当科学配置农村生活垃圾转运站，配备密闭的垃圾转运车辆，提高农村生活垃圾收集处理能力。
乡镇和街道职责
-/
def check_43f16a4da418_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "科学配置农村生活垃圾转运站，配备密闭的垃圾转运车辆，提高农村生活垃圾收集处理能力", false⟩
theorem rule_43f16a4da418_34 (xs : List Entry) :
    review check_43f16a4da418_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43f16a4da418_34 x :=
  witness _ _
example : tests check_43f16a4da418_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内饮用水水源地保护的有关工作。
乡镇和街道职责
-/
def check_24b216551924_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内饮用水水源地保护的有关工作", false⟩
theorem rule_24b216551924_5 (xs : List Entry) :
    review check_24b216551924_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24b216551924_5 x :=
  witness _ _
example : tests check_24b216551924_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第十二条（节选）　任何单位和个人不得损毁、擅自移动饮用水水源保护区边界地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_24b216551924_12 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动饮用水水源保护区边界地理界标、警示标志和隔离防护设施", true⟩
theorem rule_24b216551924_12 (xs : List Entry) :
    review check_24b216551924_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24b216551924_12 x :=
  witness _ _
example : tests check_24b216551924_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
