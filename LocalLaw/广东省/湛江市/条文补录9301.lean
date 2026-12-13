import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门应当采取下列措施，构建产业链、供应链协同发展服务体系：（一）推动内部体制机制互通；（二）破除生产要素的流通壁垒，推动资本、人才和知识等生产要素的自由流通；（三）建立跨区域产业合作创新平台和产业技术联盟，推进产业协同创新，推动资本、人才和知识等生产要素集聚，形成完备的创新产业生态链；（四）构建多层面、跨区域的产业合作协调机制，促进产业互补和产业合理布局。
按项核对办理要求
-/
def check_5f37970b3d5d_35 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当采取下列措施，构建产业链、供应链协同发展服务体系：", .duty, ["推动内部体制机制互通", "破除生产要素的流通壁垒，推动资本、人才和知识等生产要素的自由流通", "建立跨区域产业合作创新平台和产业技术联盟，推进产业协同创新，推动资本、人才和知识等生产要素集聚，形成完备的创新产业生态链", "构建多层面、跨区域的产业合作协调机制，促进产业互补和产业合理布局"]⟩
theorem rule_5f37970b3d5d_35 (i : Nat) (e : Evidence) :
    review check_5f37970b3d5d_35 i e = positive check_5f37970b3d5d_35.mode ↔
    e.scope check_5f37970b3d5d_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f37970b3d5d_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f37970b3d5d_35 i e
example : tests check_5f37970b3d5d_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十八条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_8f14e4ea4198_28 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_8f14e4ea4198_28 (i : Nat) (e : Evidence) :
    review check_8f14e4ea4198_28 i e = positive check_8f14e4ea4198_28.mode ↔
    e.scope check_8f14e4ea4198_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f14e4ea4198_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f14e4ea4198_28 i e
example : tests check_8f14e4ea4198_28 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十四条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_8f14e4ea4198_44 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定由设区的市制定地方性法规的"]⟩
theorem rule_8f14e4ea4198_44 (i : Nat) (e : Evidence) :
    review check_8f14e4ea4198_44 i e = positive check_8f14e4ea4198_44.mode ↔
    e.scope check_8f14e4ea4198_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f14e4ea4198_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f14e4ea4198_44 i e
example : tests check_8f14e4ea4198_44 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第十一条（节选）　下列资金属于业主共有，应当纳入业主共有资金账户进行管理：（一）小区公共区域广告位收入、小区公共车位租赁收入等利用共有部分产生的收入，在扣除合理成本之后所得收益；（二）管理规约明确约定或者业主共同决定由全体业主共同分摊交纳的费用；（三）业主共同决定实行自行管理，按照自行管理方案分摊交纳的管理费；（四）共有部分被依法征收、征用的补偿费；（五）共有资金产生的孳息；（六）其他合法共有收入。
按项核对办理要求
-/
def check_fe565ba2ea69_11 : Rule :=
  ⟨"下列资金属于业主共有，应当纳入业主共有资金账户进行管理：", .duty, ["小区公共区域广告位收入、小区公共车位租赁收入等利用共有部分产生的收入，在扣除合理成本之后所得收益", "管理规约明确约定或者业主共同决定由全体业主共同分摊交纳的费用", "业主共同决定实行自行管理，按照自行管理方案分摊交纳的管理费", "共有部分被依法征收、征用的补偿费", "共有资金产生的孳息", "其他合法共有收入"]⟩
theorem rule_fe565ba2ea69_11 (i : Nat) (e : Evidence) :
    review check_fe565ba2ea69_11 i e = positive check_fe565ba2ea69_11.mode ↔
    e.scope check_fe565ba2ea69_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe565ba2ea69_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fe565ba2ea69_11 i e
example : tests check_fe565ba2ea69_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
