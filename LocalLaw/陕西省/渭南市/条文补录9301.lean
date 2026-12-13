import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第八条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）本市行政区域内特别重大事项。
按项核对地方立法事项
-/
def check_c2820e8b8453_8 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "本市行政区域内特别重大事项"]⟩
theorem rule_c2820e8b8453_8 (i : Nat) (e : Evidence) :
    review check_c2820e8b8453_8 i e = positive check_c2820e8b8453_8.mode ↔
    e.scope check_c2820e8b8453_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2820e8b8453_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2820e8b8453_8 i e
example : tests check_c2820e8b8453_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十七条（节选）　市、县（市、区）人民政府有关部门按照下列规定履行扬尘污染防治相关职责：（一）住房和城乡建设行政主管部门负责城市规划区外建筑工地和市政工程施工活动、预拌混凝土等扬尘污染防治的监督管理工作；（二）城市管理执法行政主管部门负责城市规划区内建筑工地、城市道路、建筑垃圾运输和处置场所等扬尘污染防治的监督管理工作；（三）自然资源和规划行政主管部门负责违法用地、违法取土以及矿产资源开发利用和矿山地质环境治理等扬尘污染防治的监督管理工作；（四）交通运输行政主管部门负责公路扬尘污染防治的监督管理工作；（五）水行政主管部门按权限负责水利工程施工活动以及河道管理范围内砂场扬尘污染防治的监督管理工作；（六）生态环境行政主管部门负责工业企业物料堆场扬尘污染防治的监督管理工作。
按项核对办理规定
-/
def check_baec4ad0fda2_27 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门按照下列规定履行扬尘污染防治相关职责：", .standard, ["住房和城乡建设行政主管部门负责城市规划区外建筑工地和市政工程施工活动、预拌混凝土等扬尘污染防治的监督管理工作", "城市管理执法行政主管部门负责城市规划区内建筑工地、城市道路、建筑垃圾运输和处置场所等扬尘污染防治的监督管理工作", "自然资源和规划行政主管部门负责违法用地、违法取土以及矿产资源开发利用和矿山地质环境治理等扬尘污染防治的监督管理工作", "交通运输行政主管部门负责公路扬尘污染防治的监督管理工作", "水行政主管部门按权限负责水利工程施工活动以及河道管理范围内砂场扬尘污染防治的监督管理工作", "生态环境行政主管部门负责工业企业物料堆场扬尘污染防治的监督管理工作"]⟩
theorem rule_baec4ad0fda2_27 (i : Nat) (e : Evidence) :
    review check_baec4ad0fda2_27 i e = positive check_baec4ad0fda2_27.mode ↔
    e.scope check_baec4ad0fda2_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baec4ad0fda2_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_baec4ad0fda2_27 i e
example : tests check_baec4ad0fda2_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第三十一条（节选）　在韩城古城范围内进行下列活动，应当制定保护方案，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在历史文化街区核心保护范围内进行影视摄制、举办大型群众性活动；（三）其他影响传统格局、历史风貌或者历史建筑安全的活动。
按项核对办理要求
-/
def check_8710586137b1_31 : Rule :=
  ⟨"在韩城古城范围内进行下列活动，应当制定保护方案，并依照有关法律、法规的规定办理相关手续：", .duty, ["改变园林绿地、河湖水系等自然状态的活动", "在历史文化街区核心保护范围内进行影视摄制、举办大型群众性活动", "其他影响传统格局、历史风貌或者历史建筑安全的活动"]⟩
theorem rule_8710586137b1_31 (i : Nat) (e : Evidence) :
    review check_8710586137b1_31 i e = positive check_8710586137b1_31.mode ↔
    e.scope check_8710586137b1_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8710586137b1_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8710586137b1_31 i e
example : tests check_8710586137b1_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
