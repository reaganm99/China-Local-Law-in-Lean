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

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好九华黄精的保护和产业发展工作。
乡镇和街道职责
-/
def check_0d26eba84595_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好九华黄精的保护和产业发展工作", false⟩
theorem rule_0d26eba84595_4 (xs : List Entry) :
    review check_0d26eba84595_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d26eba84595_4 x :=
  witness _ _
example : tests check_0d26eba84595_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第五条（节选）　乡、镇人民政府和街道办事处应当落实属地管理职责，做好辖区内养犬管理工作。
乡镇和街道职责
-/
def check_97f30cab418c_5 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "落实属地管理职责，做好辖区内养犬管理工作", false⟩
theorem rule_97f30cab418c_5 (xs : List Entry) :
    review check_97f30cab418c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97f30cab418c_5 x :=
  witness _ _
example : tests check_97f30cab418c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依照职责做好农村供水工作。
乡镇和街道职责
-/
def check_6ff258f3d1be_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依照职责做好农村供水工作", false⟩
theorem rule_6ff258f3d1be_4 (xs : List Entry) :
    review check_6ff258f3d1be_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ff258f3d1be_4 x :=
  witness _ _
example : tests check_6ff258f3d1be_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第五条（节选）　乡、镇人民政府和街道办事处应当做好辖区内古建筑的保护工作。
乡镇和街道职责
-/
def check_d8df5b731ae0_5 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "做好辖区内古建筑的保护工作", false⟩
theorem rule_d8df5b731ae0_5 (xs : List Entry) :
    review check_d8df5b731ae0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8df5b731ae0_5 x :=
  witness _ _
example : tests check_d8df5b731ae0_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第七条（节选）　村民委员会、居民委员会应当就本区域内有关古建筑保护事项依法组织制定公约，协助开展古建筑保护工作。
村居委员会职责
-/
def check_d8df5b731ae0_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "就本区域内有关古建筑保护事项依法组织制定公约，协助开展古建筑保护工作", false⟩
theorem rule_d8df5b731ae0_7 (xs : List Entry) :
    review check_d8df5b731ae0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8df5b731ae0_7 x :=
  witness _ _
example : tests check_d8df5b731ae0_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十八条（节选）　各级人民政府和市、县、区人民政府有关部门应当根据有关法律、法规、规章、上级人民政府及其有关部门的应急预案以及本地区的实际情况，制定相应的城市管理突发事件应急预案。
各级职责
-/
def check_9ddf1a8e5ec8_38 : Rule := ⟨.localLevels, "各级人民政府和市、县、区人民政府有关部门", "根据有关法律、法规、规章、上级人民政府及其有关部门的应急预案以及本地区的实际情况，制定相应的城市管理突发事件应急预案", false⟩
theorem rule_9ddf1a8e5ec8_38 (xs : List Entry) :
    review check_9ddf1a8e5ec8_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ddf1a8e5ec8_38 x :=
  witness _ _
example : tests check_9ddf1a8e5ec8_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十八条（节选）　乡、镇人民政府和街道办事处应当在执法调查取证、文书送达、行政强制执行等方面协助城市管理行政主管部门和相关行政管理部门工作。
乡镇和街道职责
-/
def check_9ddf1a8e5ec8_48 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "在执法调查取证、文书送达、行政强制执行等方面协助城市管理行政主管部门和相关行政管理部门工作", false⟩
theorem rule_9ddf1a8e5ec8_48 (xs : List Entry) :
    review check_9ddf1a8e5ec8_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ddf1a8e5ec8_48 x :=
  witness _ _
example : tests check_9ddf1a8e5ec8_48 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照职责组织实施居家养老服务工作，配置、运营和管理辖区居家养老服务设施，指导村民委员会、居民委员会开展居家养老服务，督促养老服务机构、基层医疗卫生机构、志愿服务组织、企业事业单位以及其他社会组织依法开展居家养老服务。
乡镇和街道职责
-/
def check_a25ae08e6792_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责组织实施居家养老服务工作，配置、运营和管理辖区居家养老服务设施，指导村民委员会、居民委员会开展居家养老服务，督促养老服务机构、基层医疗卫生机构、志愿服务组织、企业事业单位以及其他社会组织依法开展居家养老服务", false⟩
theorem rule_a25ae08e6792_7 (xs : List Entry) :
    review check_a25ae08e6792_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a25ae08e6792_7 x :=
  witness _ _
example : tests check_a25ae08e6792_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当组织对居家老年人进行定期探访，做好特殊困难居家老年人的日常探访工作。
乡镇和街道职责
-/
def check_a25ae08e6792_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织对居家老年人进行定期探访，做好特殊困难居家老年人的日常探访工作", false⟩
theorem rule_a25ae08e6792_20 (xs : List Entry) :
    review check_a25ae08e6792_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a25ae08e6792_20 x :=
  witness _ _
example : tests check_a25ae08e6792_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第六条（节选）　乡、镇人民政府和街道办事处应当按照要求做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_13d2d2e04aa2_6 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "按照要求做好本辖区内的文明行为促进工作", false⟩
theorem rule_13d2d2e04aa2_6 (xs : List Entry) :
    review check_13d2d2e04aa2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13d2d2e04aa2_6 x :=
  witness _ _
example : tests check_13d2d2e04aa2_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十七条（节选）　村民委员会、居民委员会应当支持议事会、道德评议会、红白理事会、禁赌禁毒协会等组织发挥对不文明行为的监督作用。
村居委员会职责
-/
def check_13d2d2e04aa2_27 : Rule := ⟨.committees, "村民委员会、居民委员会", "支持议事会、道德评议会、红白理事会、禁赌禁毒协会等组织发挥对不文明行为的监督作用", false⟩
theorem rule_13d2d2e04aa2_27 (xs : List Entry) :
    review check_13d2d2e04aa2_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13d2d2e04aa2_27 x :=
  witness _ _
example : tests check_13d2d2e04aa2_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好辖区内河道采砂的日常管理和纠纷调处等工作。
乡镇和街道职责
-/
def check_5d04df693b27_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好辖区内河道采砂的日常管理和纠纷调处等工作", false⟩
theorem rule_5d04df693b27_5 (xs : List Entry) :
    review check_5d04df693b27_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d04df693b27_5 x :=
  witness _ _
example : tests check_5d04df693b27_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好爱国卫生工作，推进基层网格化管理。
乡镇和街道职责
-/
def check_1d40e6196a55_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好爱国卫生工作，推进基层网格化管理", false⟩
theorem rule_1d40e6196a55_6 (xs : List Entry) :
    review check_1d40e6196a55_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d40e6196a55_6 x :=
  witness _ _
example : tests check_1d40e6196a55_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
