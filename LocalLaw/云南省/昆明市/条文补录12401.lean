import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十六条（节选）　市人民代表大会选举的常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的专门委员会组成人员，由主席团发布市人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_2a43a59234a9_76 : Rule :=
  ⟨"市人民代表大会选举的常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，通过的专门委员会组成人员，", "主席团", .listed, "发布市人民代表大会公告予以公布"⟩
theorem rule_2a43a59234a9_76 (e : Evidence) :
    recorded check_2a43a59234a9_76 e = true ↔ e.inScope check_2a43a59234a9_76.context = true ∧
      e.sameMatter = true ∧ required check_2a43a59234a9_76 e :=
  recorded_iff check_2a43a59234a9_76 e
example : tests check_2a43a59234a9_76 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第四十一条（节选）　违反本条例第二十三条规定，工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由县（市、区）绿化行政管理部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_9068056a7dfd_41 : Rule :=
  ⟨"违反本条例第二十三条规定，工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，", "县（市、区）绿化行政管理部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_9068056a7dfd_41 (e : Evidence) :
    recorded check_9068056a7dfd_41 e = true ↔ e.inScope check_9068056a7dfd_41.context = true ∧
      e.sameMatter = true ∧ required check_9068056a7dfd_41 e :=
  recorded_iff check_9068056a7dfd_41 e
example : tests check_9068056a7dfd_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十三条（节选）　工会劳动法律监督委员会发现用人单位违反劳动法律、法规，侵害职工合法权益的，应当向工会报告，由工会提出意见，用人单位应当及时改正并给予答复。
明列经办方与办理记录
-/
def check_34dc228e38ec_13 : Rule :=
  ⟨"工会劳动法律监督委员会发现用人单位违反劳动法律、法规，侵害职工合法权益的，应当向工会报告，", "工会", .listed, "提出意见，用人单位应当及时改正并给予答复"⟩
theorem rule_34dc228e38ec_13 (e : Evidence) :
    recorded check_34dc228e38ec_13 e = true ↔ e.inScope check_34dc228e38ec_13.context = true ∧
      e.sameMatter = true ∧ required check_34dc228e38ec_13 e :=
  recorded_iff check_34dc228e38ec_13 e
example : tests check_34dc228e38ec_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十条（节选）　《工会劳动法律监督意见书》由各级工会主席或者副主席签发。
备选经办方的同案记录
-/
def check_34dc228e38ec_20 : Rule :=
  ⟨"《工会劳动法律监督意见书》", "各级工会主席", .either "副主席", "签发"⟩
theorem rule_34dc228e38ec_20 (e : Evidence) :
    recorded check_34dc228e38ec_20 e = true ↔ e.inScope check_34dc228e38ec_20.context = true ∧
      e.sameMatter = true ∧ required check_34dc228e38ec_20 e :=
  recorded_iff check_34dc228e38ec_20 e
example : tests check_34dc228e38ec_20 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十一条（节选）　《工会劳动法律监督意见书》、《工会劳动法律监督建议书》样式由昆明市工会劳动法律监督委员会统一印制。
明列经办方与办理记录
-/
def check_34dc228e38ec_21 : Rule :=
  ⟨"《工会劳动法律监督意见书》、《工会劳动法律监督建议书》样式", "昆明市工会劳动法律监督委员会", .listed, "统一印制"⟩
theorem rule_34dc228e38ec_21 (e : Evidence) :
    recorded check_34dc228e38ec_21 e = true ↔ e.inScope check_34dc228e38ec_21.context = true ∧
      e.sameMatter = true ∧ required check_34dc228e38ec_21 e :=
  recorded_iff check_34dc228e38ec_21 e
example : tests check_34dc228e38ec_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三十条（节选）　违反本条例第十一条第（一）项，第十二条第（一）、（二）项，第十三条第（一）项，第十四条规定的，由县级以上人民政府依法责令停业或者关闭。
明列经办方与办理记录
-/
def check_846d07661d62_30 : Rule :=
  ⟨"违反本条例第十一条第（一）项，第十二条第（一）、（二）项，第十三条第（一）项，第十四条规定的，", "县级以上人民政府", .listed, "依法责令停业或者关闭"⟩
theorem rule_846d07661d62_30 (e : Evidence) :
    recorded check_846d07661d62_30 e = true ↔ e.inScope check_846d07661d62_30.context = true ∧
      e.sameMatter = true ∧ required check_846d07661d62_30 e :=
  recorded_iff check_846d07661d62_30 e
example : tests check_846d07661d62_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第四十一条（节选）　违反本条例规定，投标人在知识产权方面弄虚作假、骗取中标的，中标无效，由有关行政监督部门取消其三年内参加依法必须进行招标的项目的投标资格。
明列经办方与办理记录
-/
def check_6932ab7639aa_41 : Rule :=
  ⟨"违反本条例规定，投标人在知识产权方面弄虚作假、骗取中标的，中标无效，", "有关行政监督部门", .listed, "取消其三年内参加依法必须进行招标的项目的投标资格"⟩
theorem rule_6932ab7639aa_41 (e : Evidence) :
    recorded check_6932ab7639aa_41 e = true ↔ e.inScope check_6932ab7639aa_41.context = true ∧
      e.sameMatter = true ∧ required check_6932ab7639aa_41 e :=
  recorded_iff check_6932ab7639aa_41 e
example : tests check_6932ab7639aa_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第四十二条（节选）　知识产权行政管理部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，或者泄露在知识产权保护和管理工作中知悉的商业秘密，侵犯当事人合法权益的，由相关行政主管部门或者行政监察机关依法给予处分。
备选经办方的同案记录
-/
def check_6932ab7639aa_42 : Rule :=
  ⟨"知识产权行政管理部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，或者泄露在知识产权保护和管理工作中知悉的商业秘密，侵犯当事人合法权益的，", "相关行政主管部门", .either "行政监察机关", "依法给予处分"⟩
theorem rule_6932ab7639aa_42 (e : Evidence) :
    recorded check_6932ab7639aa_42 e = true ↔ e.inScope check_6932ab7639aa_42.context = true ∧
      e.sameMatter = true ∧ required check_6932ab7639aa_42 e :=
  recorded_iff check_6932ab7639aa_42 e
example : tests check_6932ab7639aa_42 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第二十一条（节选）　度假区内的单位和个人违反有关法律、法规、规章的，由管委会综合行政执法部门和其他有关行政管理部门按照权限依法处理。
明列经办方与办理记录
-/
def check_673143c14a88_21 : Rule :=
  ⟨"度假区内的单位和个人违反有关法律、法规、规章的，", "管委会综合行政执法部门和其他有关行政管理部门", .listed, "按照权限依法处理"⟩
theorem rule_673143c14a88_21 (e : Evidence) :
    recorded check_673143c14a88_21 e = true ↔ e.inScope check_673143c14a88_21.context = true ∧
      e.sameMatter = true ∧ required check_673143c14a88_21 e :=
  recorded_iff check_673143c14a88_21 e
example : tests check_673143c14a88_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
