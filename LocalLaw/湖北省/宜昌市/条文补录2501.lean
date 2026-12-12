import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第十条（节选）　有关专门委员会、常务委员会工作机构以及有关方面应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_661ebb005e7d_10 : Rule := ⟨"有关专门委员会、常务委员会工作机构以及有关方面", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_661ebb005e7d_10 (e : Evidence) :
    review check_661ebb005e7d_10 e = .met ↔ fulfilled check_661ebb005e7d_10 e :=
  met_iff check_661ebb005e7d_10 e
example : tests check_661ebb005e7d_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第十条（节选）　市人民政府自然资源和城乡建设部门编制控制性详细规划时，应当依法落实城区滨江风貌管控要求，
行动合法性核对
-/
def check_6fdaed2cfb66_10 : Rule := ⟨"市人民政府自然资源和城乡建设部门编制控制性详细规划时，", .lawful, "依法", "落实城区滨江风貌管控要求"⟩
theorem rule_6fdaed2cfb66_10 (e : Evidence) :
    review check_6fdaed2cfb66_10 e = .met ↔ fulfilled check_6fdaed2cfb66_10 e :=
  met_iff check_6fdaed2cfb66_10 e
example : tests check_6fdaed2cfb66_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第十一条（节选）　在施工中应当严格执行扬尘污染防治实施方案。
办理程度核对
-/
def check_31de57e66cc9_11 : Rule := ⟨"在施工中", .quality, "严格", "执行扬尘污染防治实施方案"⟩
theorem rule_31de57e66cc9_11 (e : Evidence) :
    review check_31de57e66cc9_11 e = .met ↔ fulfilled check_31de57e66cc9_11 e :=
  met_iff check_31de57e66cc9_11 e
example : tests check_31de57e66cc9_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第三十五条（节选）　广播、电视、报刊、网络平台和手机客户端等大众传播媒介应当积极宣传文明行为规范和先进事迹，
办理程度核对
-/
def check_ac409b269bea_35 : Rule := ⟨"广播、电视、报刊、网络平台和手机客户端等大众传播媒介", .quality, "积极", "宣传文明行为规范和先进事迹"⟩
theorem rule_ac409b269bea_35 (e : Evidence) :
    review check_ac409b269bea_35 e = .met ↔ fulfilled check_ac409b269bea_35 e :=
  met_iff check_ac409b269bea_35 e
example : tests check_ac409b269bea_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第十三条（节选）　沮漳河流域水资源保护与利用，应当优先满足居民生活用水，
行动优先性核对
-/
def check_5322ac292f95_13 : Rule := ⟨"沮漳河流域水资源保护与利用，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_5322ac292f95_13 (e : Evidence) :
    review check_5322ac292f95_13 e = .met ↔ fulfilled check_5322ac292f95_13 e :=
  met_iff check_5322ac292f95_13 e
example : tests check_5322ac292f95_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十一条（节选）　城市新区、各类园区、成片开发区应当全面落实海绵城市建设要求，
办理程度核对
-/
def check_1c53010df2f2_11 : Rule := ⟨"城市新区、各类园区、成片开发区", .quality, "全面", "落实海绵城市建设要求"⟩
theorem rule_1c53010df2f2_11 (e : Evidence) :
    review check_1c53010df2f2_11 e = .met ↔ fulfilled check_1c53010df2f2_11 e :=
  met_iff check_1c53010df2f2_11 e
example : tests check_1c53010df2f2_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十六条（节选）　住房和城乡建设、水利和湖泊、交通运输、林业和园林等部门应当按照各自职责将海绵城市建设内容纳入工程质量监督范围，
行动与明示依据核对
-/
def check_1c53010df2f2_16 : Rule := ⟨"住房和城乡建设、水利和湖泊、交通运输、林业和园林等部门", .reference, "按照各自职责", "将海绵城市建设内容纳入工程质量监督范围"⟩
theorem rule_1c53010df2f2_16 (e : Evidence) :
    review check_1c53010df2f2_16 e = .met ↔ fulfilled check_1c53010df2f2_16 e :=
  met_iff check_1c53010df2f2_16 e
example : tests check_1c53010df2f2_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
