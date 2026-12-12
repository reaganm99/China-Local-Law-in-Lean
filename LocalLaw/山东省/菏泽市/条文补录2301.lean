import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第九条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和省有关技术标准和规范。
并列行为核对
-/
def check_bc7809cddabc_9 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家和省有关技术标准和规范"⟩
theorem rule_bc7809cddabc_9 (e : Evidence) :
    review check_bc7809cddabc_9 e = .met ↔ fulfilled check_bc7809cddabc_9 e :=
  met_iff check_bc7809cddabc_9 e
example : tests check_bc7809cddabc_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十八条（节选）　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_fa0e2ee84748_58 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_fa0e2ee84748_58 (e : Evidence) :
    review check_fa0e2ee84748_58 e = .met ↔ fulfilled check_fa0e2ee84748_58 e :=
  met_iff check_fa0e2ee84748_58 e
example : tests check_fa0e2ee84748_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十九条（节选）　以拍卖、招标等方式依法处置不动产的，负责处置的机构应当事先向城乡规划主管部门核实标的物所附着地块的相关规划条件，并在拍卖、招标等文件中予以明确。
并列行为核对
-/
def check_9565b474d907_29 : Rule := ⟨"以拍卖、招标等方式依法处置不动产的，负责处置的机构", "事先向城乡规划主管部门核实标的物所附着地块的相关规划条件", .none, "在拍卖、招标等文件中予以明确"⟩
theorem rule_9565b474d907_29 (e : Evidence) :
    review check_9565b474d907_29 e = .met ↔ fulfilled check_9565b474d907_29 e :=
  met_iff check_9565b474d907_29 e
example : tests check_9565b474d907_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十六条（节选）　旅游经营者提供的商品和服务应当明码标价、质价相符，并符合保障人身、财产安全的要求。
并列行为核对
-/
def check_309a301c4f9c_26 : Rule := ⟨"旅游经营者提供的商品和服务", "明码标价、质价相符", .none, "符合保障人身、财产安全的要求"⟩
theorem rule_309a301c4f9c_26 (e : Evidence) :
    review check_309a301c4f9c_26 e = .met ↔ fulfilled check_309a301c4f9c_26 e :=
  met_iff check_309a301c4f9c_26 e
example : tests check_309a301c4f9c_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
