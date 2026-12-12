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

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十三条（节选）　各级人民政府以及农业农村、商务、市场监管等部门应当推进乡村现代物流体系发展，支持农产品批发市场、综合加工配送中心、产地集中配送中心和冷链储藏体系建设，培育壮大乡村电子商务产业。
各级职责
-/
def check_ca920355f6b8_33 : Rule := ⟨.localLevels, "各级人民政府以及农业农村、商务、市场监管等部门", "推进乡村现代物流体系发展，支持农产品批发市场、综合加工配送中心、产地集中配送中心和冷链储藏体系建设，培育壮大乡村电子商务产业", false⟩
theorem rule_ca920355f6b8_33 (xs : List Entry) :
    review check_ca920355f6b8_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca920355f6b8_33 x :=
  witness _ _
example : tests check_ca920355f6b8_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十六条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_cf4c0f4f1741_16 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_cf4c0f4f1741_16 (xs : List Entry) :
    review check_cf4c0f4f1741_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf4c0f4f1741_16 x :=
  witness _ _
example : tests check_cf4c0f4f1741_16 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十条（节选）　任何单位和个人不得擅自拆除公共环境卫生设施。
普遍禁止
-/
def check_e4f9fb83b21e_50 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除公共环境卫生设施", true⟩
theorem rule_e4f9fb83b21e_50 (xs : List Entry) :
    review check_e4f9fb83b21e_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4f9fb83b21e_50 x :=
  witness _ _
example : tests check_e4f9fb83b21e_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十条（节选）　本市各级人民政府应当引导地理标志的申请、运用和保护，鼓励和支持客家菜相关企业按照国家相关规定申请地理标志产品保护并在其地理标志产品上使用地理标志专用标志，提升客家菜品牌。
各级职责
-/
def check_825d5d748cb5_10 : Rule := ⟨.localLevels, "本市各级人民政府", "引导地理标志的申请、运用和保护，鼓励和支持客家菜相关企业按照国家相关规定申请地理标志产品保护并在其地理标志产品上使用地理标志专用标志，提升客家菜品牌", false⟩
theorem rule_825d5d748cb5_10 (xs : List Entry) :
    review check_825d5d748cb5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_825d5d748cb5_10 x :=
  witness _ _
example : tests check_825d5d748cb5_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第六条（节选）　居民委员会、村民委员会应当推动文明行为规范纳入居民公约、村规民约，加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_33f646c2e048_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "推动文明行为规范纳入居民公约、村规民约，加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作", false⟩
theorem rule_33f646c2e048_6 (xs : List Entry) :
    review check_33f646c2e048_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_33f646c2e048_6 x :=
  witness _ _
example : tests check_33f646c2e048_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十四条（节选）　村（居）民委员会应当配合有关部门做好暴雨灾害监测站点建设和维护工作，并根据需要补充设置人工雨量观测筒、水位尺等监测设施、设备。
村居委员会职责
-/
def check_4ea2c4fcaf04_14 : Rule := ⟨.committees, "村（居）民委员会", "配合有关部门做好暴雨灾害监测站点建设和维护工作，并根据需要补充设置人工雨量观测筒、水位尺等监测设施、设备", false⟩
theorem rule_4ea2c4fcaf04_14 (xs : List Entry) :
    review check_4ea2c4fcaf04_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ea2c4fcaf04_14 x :=
  witness _ _
example : tests check_4ea2c4fcaf04_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第五条（节选）　村民委员会、居民委员会应当组织制定村规民约、居民公约，协助做好辖区内祭祀、宗教活动和其他野外用火的安全管理，组织开展巡山护林和森林防火宣传教育，督促护林员履行职责。
村居委员会职责
-/
def check_5a80f99b64eb_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织制定村规民约、居民公约，协助做好辖区内祭祀、宗教活动和其他野外用火的安全管理，组织开展巡山护林和森林防火宣传教育，督促护林员履行职责", false⟩
theorem rule_5a80f99b64eb_5 (xs : List Entry) :
    review check_5a80f99b64eb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a80f99b64eb_5 x :=
  witness _ _
example : tests check_5a80f99b64eb_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第十一条（节选）　本市各级人民政府以及林业、公安、应急管理部门应当按照职责分工开展经常性的森林防火宣传教育活动，每年9月为全市森林防火宣传月，重点普及森林防火相关法律、法规和森林防火安全知识。
各级职责
-/
def check_5a80f99b64eb_11 : Rule := ⟨.localLevels, "本市各级人民政府以及林业、公安、应急管理部门", "按照职责分工开展经常性的森林防火宣传教育活动，每年9月为全市森林防火宣传月，重点普及森林防火相关法律、法规和森林防火安全知识", false⟩
theorem rule_5a80f99b64eb_11 (xs : List Entry) :
    review check_5a80f99b64eb_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a80f99b64eb_11 x :=
  witness _ _
example : tests check_5a80f99b64eb_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
