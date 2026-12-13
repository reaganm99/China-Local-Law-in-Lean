import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第二十二条（节选）　县级以上人民政府建立健全乡村人才工作机制，
制度建立和完善分项核对
-/
def check_bf45ff4b7389_22 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, (some .strengthen), "乡村人才工作机制"⟩
theorem rule_bf45ff4b7389_22 (e : Evidence) :
    review check_bf45ff4b7389_22 e = .matched ↔ confirmed check_bf45ff4b7389_22 e :=
  matched_iff check_bf45ff4b7389_22 e
example : tests check_bf45ff4b7389_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五十三条（节选）　自治区建立民族团结进步创建工作机制，
制度建设动作核对
-/
def check_4959a571f2ad_53 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "民族团结进步创建工作机制"⟩
theorem rule_4959a571f2ad_53 (e : Evidence) :
    review check_4959a571f2ad_53 e = .matched ↔ confirmed check_4959a571f2ad_53 e :=
  matched_iff check_4959a571f2ad_53 e
example : tests check_4959a571f2ad_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十二条（节选）　通信设施保护工作实行各级人民政府主导、通信管理机构监督、政府有关部门协同、通信业务经营者承担、社会普遍参与的机制。
制度运行与推行核对
-/
def check_3afcb192b6e7_22 : Rule :=
  ⟨"通信设施保护工作", .stated, "", .operate, none, "各级人民政府主导、通信管理机构监督、政府有关部门协同、通信业务经营者承担、社会普遍参与的机制"⟩
theorem rule_3afcb192b6e7_22 (e : Evidence) :
    review check_3afcb192b6e7_22 e = .matched ↔ confirmed check_3afcb192b6e7_22 e :=
  matched_iff check_3afcb192b6e7_22 e
example : tests check_3afcb192b6e7_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第七条（节选）　开发区实行封闭式管理、开放式运营、自主式开发、一站式服务的运行机制。
制度运行与推行核对
-/
def check_8dbf4e1cf7ea_7 : Rule :=
  ⟨"开发区", .stated, "", .operate, none, "封闭式管理、开放式运营、自主式开发、一站式服务的运行机制"⟩
theorem rule_8dbf4e1cf7ea_7 (e : Evidence) :
    review check_8dbf4e1cf7ea_7 e = .matched ↔ confirmed check_8dbf4e1cf7ea_7 e :=
  matched_iff check_8dbf4e1cf7ea_7 e
example : tests check_8dbf4e1cf7ea_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第八条（节选）　自治区人民政府建立开发区工作协调机制，
制度建设动作核对
-/
def check_8dbf4e1cf7ea_8 : Rule :=
  ⟨"自治区人民政府", .stated, "", .establish, none, "开发区工作协调机制"⟩
theorem rule_8dbf4e1cf7ea_8 (e : Evidence) :
    review check_8dbf4e1cf7ea_8 e = .matched ↔ confirmed check_8dbf4e1cf7ea_8 e :=
  matched_iff check_8dbf4e1cf7ea_8 e
example : tests check_8dbf4e1cf7ea_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十六条（节选）　开发区管委会对各园区市场主体实行以事中、事后监督管理为主的动态监督管理，
制度运行与推行核对
-/
def check_8dbf4e1cf7ea_16 : Rule :=
  ⟨"开发区管委会对各园区市场主体", .stated, "", .operate, none, "以事中、事后监督管理为主的动态监督管理"⟩
theorem rule_8dbf4e1cf7ea_16 (e : Evidence) :
    review check_8dbf4e1cf7ea_16 e = .matched ↔ confirmed check_8dbf4e1cf7ea_16 e :=
  matched_iff check_8dbf4e1cf7ea_16 e
example : tests check_8dbf4e1cf7ea_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十三条（节选）　开发区建立土地节约、集约利用的动态评估、监督管理、考核与奖惩机制，
制度建设动作核对
-/
def check_8dbf4e1cf7ea_23 : Rule :=
  ⟨"开发区", .stated, "", .establish, none, "土地节约、集约利用的动态评估、监督管理、考核与奖惩机制"⟩
theorem rule_8dbf4e1cf7ea_23 (e : Evidence) :
    review check_8dbf4e1cf7ea_23 e = .matched ↔ confirmed check_8dbf4e1cf7ea_23 e :=
  matched_iff check_8dbf4e1cf7ea_23 e
example : tests check_8dbf4e1cf7ea_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
