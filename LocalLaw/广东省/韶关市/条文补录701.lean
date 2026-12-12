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

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_da5f5b2408cd_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志牌", true⟩
theorem rule_da5f5b2408cd_12 (xs : List Entry) :
    review check_da5f5b2408cd_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da5f5b2408cd_12 x :=
  witness _ _
example : tests check_da5f5b2408cd_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十五条（节选）　任何单位和个人不得擅自拆除、迁移传统风貌建筑。
普遍禁止
-/
def check_da5f5b2408cd_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移传统风貌建筑", true⟩
theorem rule_da5f5b2408cd_15 (xs : List Entry) :
    review check_da5f5b2408cd_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da5f5b2408cd_15 x :=
  witness _ _
example : tests check_da5f5b2408cd_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第三十一条（节选）　任何单位和个人不得将危险废物、工业固体废物、农业固体废物、生活垃圾混入建筑垃圾进行处置。
普遍禁止
-/
def check_48c968b262ab_31 : Rule := ⟨.publicActors, "任何单位和个人", "将危险废物、工业固体废物、农业固体废物、生活垃圾混入建筑垃圾进行处置", true⟩
theorem rule_48c968b262ab_31 (xs : List Entry) :
    review check_48c968b262ab_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48c968b262ab_31 x :=
  witness _ _
example : tests check_48c968b262ab_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第六条（节选）　村民委员会、居民委员会应当将文明行为规范纳入村规民约、居民公约，协助镇（乡）人民政府、街道办事处推进文明行为促进工作，加强对文明行为的宣传和引导。
村居委员会职责
-/
def check_f2c5ccbe066d_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "将文明行为规范纳入村规民约、居民公约，协助镇（乡）人民政府、街道办事处推进文明行为促进工作，加强对文明行为的宣传和引导", false⟩
theorem rule_f2c5ccbe066d_6 (xs : List Entry) :
    review check_f2c5ccbe066d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2c5ccbe066d_6 x :=
  witness _ _
example : tests check_f2c5ccbe066d_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第四十条（节选）　任何单位和个人不得以威胁、侮辱或者殴打等方式打击报复劝阻人、投诉人、举报人。
普遍禁止
-/
def check_f2c5ccbe066d_40 : Rule := ⟨.publicActors, "任何单位和个人", "以威胁、侮辱或者殴打等方式打击报复劝阻人、投诉人、举报人", true⟩
theorem rule_f2c5ccbe066d_40 (xs : List Entry) :
    review check_f2c5ccbe066d_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2c5ccbe066d_40 x :=
  witness _ _
example : tests check_f2c5ccbe066d_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第三条（节选）　乡、镇人民政府和街道办事处应当加强对本行政区域内烟花爆竹经营的安全监督检查，协助上级人民政府有关部门依法履行烟花爆竹安全监督管理职责。
乡镇和街道职责
-/
def check_394524b89665_3 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "加强对本行政区域内烟花爆竹经营的安全监督检查，协助上级人民政府有关部门依法履行烟花爆竹安全监督管理职责", false⟩
theorem rule_394524b89665_3 (xs : List Entry) :
    review check_394524b89665_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_394524b89665_3 x :=
  witness _ _
example : tests check_394524b89665_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第十三条（节选）　县级以上人民政府应当根据森林防火需要在城镇居住区的城市公园、公共绿地、毗邻森林地带划定高火险区域，设置森林防火警示标志，开设防火隔离带，建设森林防火道路、消防水池等设施。
县级以上职责
-/
def check_3abda6679910_13 : Rule := ⟨.countyUp, "县级以上人民政府", "根据森林防火需要在城镇居住区的城市公园、公共绿地、毗邻森林地带划定高火险区域，设置森林防火警示标志，开设防火隔离带，建设森林防火道路、消防水池等设施", false⟩
theorem rule_3abda6679910_13 (xs : List Entry) :
    review check_3abda6679910_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3abda6679910_13 x :=
  witness _ _
example : tests check_3abda6679910_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
