import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十七条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构、办公室拟订有关议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_a5cd4a92aa86_17 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构、办公室拟订有关议案草案，并向常务委员会会议作说明"⟩
theorem rule_a5cd4a92aa86_17 (e : Evidence) :
    review check_a5cd4a92aa86_17 e = .allowed ↔ established check_a5cd4a92aa86_17 e :=
  established_iff check_a5cd4a92aa86_17 e
example : tests check_a5cd4a92aa86_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该地方性法规草案修改稿报送自治区人民代表大会常务委员会征求意见。
许可条件与完整事项
-/
def check_ad4a4313dbf9_55 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该地方性法规草案修改稿报送自治区人民代表大会常务委员会征求意见"⟩
theorem rule_ad4a4313dbf9_55 (e : Evidence) :
    review check_ad4a4313dbf9_55 e = .allowed ↔ established check_ad4a4313dbf9_55 e :=
  established_iff check_ad4a4313dbf9_55 e
example : tests check_ad4a4313dbf9_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十二条（节选）　任何组织和个人有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关单位及其工作人员的履行职责情况依法进行监督。
行使条件与完整事项
-/
def check_ab5c970de08e_32 : Rule := ⟨.right, none, some "任何组织和个人", .none, "对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关单位及其工作人员的履行职责情况依法进行监督"⟩
theorem rule_ab5c970de08e_32 (e : Evidence) :
    review check_ab5c970de08e_32 e = .entitled ↔ established check_ab5c970de08e_32 e :=
  established_iff check_ab5c970de08e_32 e
example : tests check_ab5c970de08e_32 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第三条（节选）　市人民政府可以根据分散供水的实际，合理确定分散式饮用水水源地的具体标准并向社会公布；
许可条件与依据
-/
def check_fad54f77c27e_3 : Rule := ⟨.may, none, some "市人民政府", .basis "根据分散供水的实际", "合理确定分散式饮用水水源地的具体标准并向社会公布"⟩
theorem rule_fad54f77c27e_3 (e : Evidence) :
    review check_fad54f77c27e_3 e = .allowed ↔ established check_fad54f77c27e_3 e :=
  established_iff check_fad54f77c27e_3 e
example : tests check_fad54f77c27e_3 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
