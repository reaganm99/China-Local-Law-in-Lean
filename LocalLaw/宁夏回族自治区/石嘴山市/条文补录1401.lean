import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第二十二条（节选）　非政府投资建设的停车设施应当符合法律、法规的规定和停车设施规划、建设标准，
标准规范核对
-/
def check_7678dc79ca7b_22 : Rule := ⟨.technical, "非政府投资建设的停车设施", "符合", "法律、法规的规定和停车设施规划、建设标准", []⟩
theorem rule_7678dc79ca7b_22 (e : Evidence) :
    review check_7678dc79ca7b_22 e = .unmet ↔ gap check_7678dc79ca7b_22 e :=
  gap_iff check_7678dc79ca7b_22 e
example : tests check_7678dc79ca7b_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第九条（节选）　城市公园内新建、改建、扩建各类服务、公共设施，应当符合城市公园修建性详细规划。
规划方案核对
-/
def check_216f9cbd1eb5_9 : Rule := ⟨.planning, "城市公园内新建、改建、扩建各类服务、公共设施，", "符合", "城市公园修建性详细规划", []⟩
theorem rule_216f9cbd1eb5_9 (e : Evidence) :
    review check_216f9cbd1eb5_9 e = .unmet ↔ gap check_216f9cbd1eb5_9 e :=
  gap_iff check_216f9cbd1eb5_9 e
example : tests check_216f9cbd1eb5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十三条（节选）　城市公园设置游乐设施，应当符合相关安全技术规范要求。
规定要求核对
-/
def check_216f9cbd1eb5_13 : Rule := ⟨.provisions, "城市公园设置游乐设施，", "符合", "相关安全技术规范要求", []⟩
theorem rule_216f9cbd1eb5_13 (e : Evidence) :
    review check_216f9cbd1eb5_13 e = .unmet ↔ gap check_216f9cbd1eb5_13 e :=
  gap_iff check_216f9cbd1eb5_13 e
example : tests check_216f9cbd1eb5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第二十四条（节选）　城市公园内驻园单位和住户的生产和生活应当遵守公园管理规定。
规定要求核对
-/
def check_216f9cbd1eb5_24 : Rule := ⟨.provisions, "城市公园内驻园单位和住户的生产和生活", "遵守", "公园管理规定", []⟩
theorem rule_216f9cbd1eb5_24 (e : Evidence) :
    review check_216f9cbd1eb5_24 e = .unmet ↔ gap check_216f9cbd1eb5_24 e :=
  gap_iff check_216f9cbd1eb5_24 e
example : tests check_216f9cbd1eb5_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十四条（节选）　新建、改建、扩建冶金、电石化工、新材料、精细化工等工业项目的环境影响评价，应当符合园区规划环评要求。
规定要求核对
-/
def check_cf4631e12b72_14 : Rule := ⟨.provisions, "新建、改建、扩建冶金、电石化工、新材料、精细化工等工业项目的环境影响评价，", "符合", "园区规划环评要求", []⟩
theorem rule_cf4631e12b72_14 (e : Evidence) :
    review check_cf4631e12b72_14 e = .unmet ↔ gap check_cf4631e12b72_14 e :=
  gap_iff check_cf4631e12b72_14 e
example : tests check_cf4631e12b72_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第九条（节选）　划定区域应当符合生态环境、公共安全、方便群众等要求，
规定要求核对
-/
def check_c60ebdb02dd1_9 : Rule := ⟨.provisions, "划定区域", "符合", "生态环境、公共安全、方便群众等要求", []⟩
theorem rule_c60ebdb02dd1_9 (e : Evidence) :
    review check_c60ebdb02dd1_9 e = .unmet ↔ gap check_c60ebdb02dd1_9 e :=
  gap_iff check_c60ebdb02dd1_9 e
example : tests check_c60ebdb02dd1_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第十一条（节选）　物业管理区域的划分应当符合法律法规的规定，
规定要求核对
-/
def check_e18d872fbe8c_11 : Rule := ⟨.provisions, "物业管理区域的划分", "符合", "法律法规的规定", []⟩
theorem rule_e18d872fbe8c_11 (e : Evidence) :
    review check_e18d872fbe8c_11 e = .unmet ↔ gap check_e18d872fbe8c_11 e :=
  gap_iff check_e18d872fbe8c_11 e
example : tests check_e18d872fbe8c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
