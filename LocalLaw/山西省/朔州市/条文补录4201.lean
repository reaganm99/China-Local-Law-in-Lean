import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十三条（节选）　有下列情况之一的，业主委员会委员资格自行终止：（一）不再具备业主身份的；（二）丧失民事行为能力的；（三）依法被限制人身自由的；（四）法律、法规以及管理规约规定的其他情形。
列举情形择一核对
-/
def check_038f39fadb8d_33 : Rule := ⟨"有", "下列情况之一的，业主委员会委员资格自行终止",
    "不再具备业主身份的", "丧失民事行为能力的", ["依法被限制人身自由的", "法律、法规以及管理规约规定的其他情形"], some "法律、法规以及管理规约规定的其他情形"⟩
theorem rule_038f39fadb8d_33 (e : Evidence) :
    review check_038f39fadb8d_33 e = .triggered ↔ hit check_038f39fadb8d_33 e :=
  hit_iff check_038f39fadb8d_33 e
example : tests check_038f39fadb8d_33 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十一条（节选）　村民符合下列情形之一的,可以向本农村集体经济组织申请使用宅基地:（一）因结婚等原因确需分户,且当前户内人均宅基地面积小于50平方米的;（二）符合政策规定迁入农村集体经济组织,落户成为正式成员且在原籍没有宅基地的;（三）现住房影响乡村建设相关规划,需要搬迁重建的;（四）现住房因自然灾害损毁或者避开地质灾害确需搬迁的;（五）原有宅基地被依法征收,或者因公共设施和公益事业建设被占用的;（六）法律、法规等规定的其他情形。
列举情形择一核对
-/
def check_32cec86be6e9_11 : Rule := ⟨"村民符合", "下列情形之一的,可以向本农村集体经济组织申请使用宅基地",
    "因结婚等原因确需分户,且当前户内人均宅基地面积小于50平方米的", "符合政策规定迁入农村集体经济组织,落户成为正式成员且在原籍没有宅基地的", ["现住房影响乡村建设相关规划,需要搬迁重建的", "现住房因自然灾害损毁或者避开地质灾害确需搬迁的", "原有宅基地被依法征收,或者因公共设施和公益事业建设被占用的", "法律、法规等规定的其他情形"], some "法律、法规等规定的其他情形"⟩
theorem rule_32cec86be6e9_11 (e : Evidence) :
    review check_32cec86be6e9_11 e = .triggered ↔ hit check_32cec86be6e9_11 e :=
  hit_iff check_32cec86be6e9_11 e
example : tests check_32cec86be6e9_11 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十二条（节选）　村民申请宅基地有下列情形之一的,不予批准:（一）村民出卖、出租、赠与原住宅后再次申请的;（二）申请另址新建住房,未签订退出原有宅基地协议的;（三）整户户口虽已合法迁入农村集体经济组织,但原籍宅基地未退出的;（四）一户多宅的;（五）虽符合分户条件,但当前户内人均宅基地面积达到或者超过50平方米的;（六）不符合法律、法规规定的其他情形。
列举情形择一核对
-/
def check_32cec86be6e9_12 : Rule := ⟨"村民申请宅基地有", "下列情形之一的,不予批准",
    "村民出卖、出租、赠与原住宅后再次申请的", "申请另址新建住房,未签订退出原有宅基地协议的", ["整户户口虽已合法迁入农村集体经济组织,但原籍宅基地未退出的", "一户多宅的", "虽符合分户条件,但当前户内人均宅基地面积达到或者超过50平方米的", "不符合法律、法规规定的其他情形"], none⟩
theorem rule_32cec86be6e9_12 (e : Evidence) :
    review check_32cec86be6e9_12 e = .triggered ↔ hit check_32cec86be6e9_12 e :=
  hit_iff check_32cec86be6e9_12 e
example : tests check_32cec86be6e9_12 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第七十条（节选）　市人民代表大会及其常务委员会制定的法规，有下列情形之一的，由常务委员会负责解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用依据的。
列举情形择一核对
-/
def check_c616770fb9e7_70 : Rule := ⟨"市人民代表大会及其常务委员会制定的法规，有", "下列情形之一的，由常务委员会负责解释",
    "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用依据的", [], none⟩
theorem rule_c616770fb9e7_70 (e : Evidence) :
    review check_c616770fb9e7_70 e = .triggered ↔ hit check_c616770fb9e7_70 e :=
  hit_iff check_c616770fb9e7_70 e
example : tests check_c616770fb9e7_70 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第三十一条（节选）　违反本条例规定有下列情形之一的，由有关机关依法处理；构成犯罪的，依法追究刑事责任：（一）拒不配合行政执法工作或者拒不执行行政处罚决定的；（二）以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人的。
列举情形择一核对
-/
def check_6584c37034c1_31 : Rule := ⟨"违反本条例规定有", "下列情形之一的，由有关机关依法处理；构成犯罪的，依法追究刑事责任",
    "拒不配合行政执法工作或者拒不执行行政处罚决定的", "以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人的", [], none⟩
theorem rule_6584c37034c1_31 (e : Evidence) :
    review check_6584c37034c1_31 e = .triggered ↔ hit check_6584c37034c1_31 e :=
  hit_iff check_6584c37034c1_31 e
example : tests check_6584c37034c1_31 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
