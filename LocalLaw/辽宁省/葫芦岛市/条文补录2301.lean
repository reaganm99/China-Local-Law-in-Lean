import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_5d22049e413e_40 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_5d22049e413e_40 (e : Evidence) :
    review check_5d22049e413e_40 e = .met ↔ fulfilled check_5d22049e413e_40 e :=
  met_iff check_5d22049e413e_40 e
example : tests check_5d22049e413e_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制委员会应当就有关问题与省人民代表大会法制委员会及有关的专门委员会进行沟通，并接受省人民代表大会法制委员会对立法工作的指导。
并列行为核对
-/
def check_5d22049e413e_53 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制委员会", "就有关问题与省人民代表大会法制委员会及有关的专门委员会进行沟通", .none, "接受省人民代表大会法制委员会对立法工作的指导"⟩
theorem rule_5d22049e413e_53 (e : Evidence) :
    review check_5d22049e413e_53 e = .met ↔ fulfilled check_5d22049e413e_53 e :=
  met_iff check_5d22049e413e_53 e
example : tests check_5d22049e413e_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第九条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和省有关技术标准和规范。
并列行为核对
-/
def check_f36863c622a0_9 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家和省有关技术标准和规范"⟩
theorem rule_f36863c622a0_9 (e : Evidence) :
    review check_f36863c622a0_9 e = .met ↔ fulfilled check_f36863c622a0_9 e :=
  met_iff check_f36863c622a0_9 e
example : tests check_f36863c622a0_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第十六条（节选）　户外广告的设置规划应当明确户外广告的设置区域、地点、规格、形状和材质等要素，并向社会公布。
并列公开核对
-/
def check_91534527b6ac_16 : Rule := ⟨"户外广告的设置规划", "明确户外广告的设置区域、地点、规格、形状和材质等要素", .audience "向社会", "公布"⟩
theorem rule_91534527b6ac_16 (e : Evidence) :
    review check_91534527b6ac_16 e = .met ↔ fulfilled check_91534527b6ac_16 e :=
  met_iff check_91534527b6ac_16 e
example : tests check_91534527b6ac_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十条（节选）　设立殡葬设施，应当符合本市殡葬设施专项规划和法律、法规规定的其他条件，并依法办理相关审批手续。
并列依据核对
-/
def check_2973d5493536_10 : Rule := ⟨"设立殡葬设施，", "符合本市殡葬设施专项规划和法律、法规规定的其他条件", .legalBasis "依法", "办理相关审批手续"⟩
theorem rule_2973d5493536_10 (e : Evidence) :
    review check_2973d5493536_10 e = .met ↔ fulfilled check_2973d5493536_10 e :=
  met_iff check_2973d5493536_10 e
example : tests check_2973d5493536_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
