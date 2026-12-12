import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第五十二条（节选）　物业服务企业应当将业主、物业使用人装饰装修的时间、地点等情况在其所在楼栋显著位置公示，并加强对装饰装修活动的现场巡查，
并列行为核对
-/
def check_a557d4ea7abe_52 : Rule := ⟨"物业服务企业", "将业主、物业使用人装饰装修的时间、地点等情况在其所在楼栋显著位置公示", .none, "加强对装饰装修活动的现场巡查"⟩
theorem rule_a557d4ea7abe_52 (e : Evidence) :
    review check_a557d4ea7abe_52 e = .met ↔ fulfilled check_a557d4ea7abe_52 e :=
  met_iff check_a557d4ea7abe_52 e
example : tests check_a557d4ea7abe_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十条（节选）　产生工业固体废物的单位委托他人贮存、运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，并依法签订书面合同，
并列依据核对
-/
def check_eae65785ef36_20 : Rule := ⟨"产生工业固体废物的单位委托他人贮存、运输、利用、处置工业固体废物的，", "对受托方的主体资格和技术能力进行核实", .legalBasis "依法", "签订书面合同"⟩
theorem rule_eae65785ef36_20 (e : Evidence) :
    review check_eae65785ef36_20 e = .met ↔ fulfilled check_eae65785ef36_20 e :=
  met_iff check_eae65785ef36_20 e
example : tests check_eae65785ef36_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十五条（节选）　社会经济条件和水库水资源开发利用条件发生重大变化，需要对水库的水功能区划和水库水质保护区范围进行调整时，应当征求社会公众意见后，按照制定程序报批、备案，并向社会公布。
并列公开核对
-/
def check_63b72d68c5c6_15 : Rule := ⟨"社会经济条件和水库水资源开发利用条件发生重大变化，需要对水库的水功能区划和水库水质保护区范围进行调整时，", "征求社会公众意见后，按照制定程序报批、备案", .audience "向社会", "公布"⟩
theorem rule_63b72d68c5c6_15 (e : Evidence) :
    review check_63b72d68c5c6_15 e = .met ↔ fulfilled check_63b72d68c5c6_15 e :=
  met_iff check_63b72d68c5c6_15 e
example : tests check_63b72d68c5c6_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十八条（节选）　对具有饮用水水源地功能的水库，市、县（市、区）人民政府应当按照法律法规的规定划定饮用水水源保护区，设立相关保护标志，并建立饮用水水源地安全评估制度，
并列行为核对
-/
def check_63b72d68c5c6_28 : Rule := ⟨"对具有饮用水水源地功能的水库，市、县（市、区）人民政府", "按照法律法规的规定划定饮用水水源保护区，设立相关保护标志", .none, "建立饮用水水源地安全评估制度"⟩
theorem rule_63b72d68c5c6_28 (e : Evidence) :
    review check_63b72d68c5c6_28 e = .met ↔ fulfilled check_63b72d68c5c6_28 e :=
  met_iff check_63b72d68c5c6_28 e
example : tests check_63b72d68c5c6_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十一条（节选）　省人民代表大会常务委员会审议报请批准的地方性法规时，市人民代表大会常务委员会应当提交书面说明，并派人列席分组会议，
并列行为核对
-/
def check_66c67b599b06_51 : Rule := ⟨"省人民代表大会常务委员会审议报请批准的地方性法规时，市人民代表大会常务委员会", "提交书面说明", .none, "派人列席分组会议"⟩
theorem rule_66c67b599b06_51 (e : Evidence) :
    review check_66c67b599b06_51 e = .met ↔ fulfilled check_66c67b599b06_51 e :=
  met_iff check_66c67b599b06_51 e
example : tests check_66c67b599b06_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
