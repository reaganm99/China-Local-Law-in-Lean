import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十五条（节选）　建筑工程项目实行农民工工资（劳务费）专用账户制度和农民工工资保证金制度，
制度运行与推行核对
-/
def check_3689c9359565_15 : Rule :=
  ⟨"建筑工程项目", .stated, "", .operate, none, "农民工工资（劳务费）专用账户制度和农民工工资保证金制度"⟩
theorem rule_3689c9359565_15 (e : Evidence) :
    review check_3689c9359565_15 e = .matched ↔ confirmed check_3689c9359565_15 e :=
  matched_iff check_3689c9359565_15 e
example : tests check_3689c9359565_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十一条（节选）　对新制定、全面修订以及对重大制度作修改的法规草案实行表决前评估制度，
制度运行与推行核对
-/
def check_1d20e7b2c661_21 : Rule :=
  ⟨"对新制定、全面修订以及对重大制度作修改的法规草案", .stated, "", .operate, none, "表决前评估制度"⟩
theorem rule_1d20e7b2c661_21 (e : Evidence) :
    review check_1d20e7b2c661_21 e = .matched ↔ confirmed check_1d20e7b2c661_21 e :=
  matched_iff check_1d20e7b2c661_21 e
example : tests check_1d20e7b2c661_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第三十九条（节选）　省人民政府统计主管部门会同工业和信息化主管部门建立健全企业技术创新统计制度，
制度建立和完善分项核对
-/
def check_7f143edc13b5_39 : Rule :=
  ⟨"省人民政府统计主管部门会同工业和信息化主管部门", .stated, "", .establish, (some .strengthen), "企业技术创新统计制度"⟩
theorem rule_7f143edc13b5_39 (e : Evidence) :
    review check_7f143edc13b5_39 e = .matched ↔ confirmed check_7f143edc13b5_39 e :=
  matched_iff check_7f143edc13b5_39 e
example : tests check_7f143edc13b5_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第三十四条（节选）　省和具备条件的设区的市、县（市、区）人民政府建立科技成果转化项目投资风险的财政有限补偿制度，
制度建设动作核对
-/
def check_71bf86719977_34 : Rule :=
  ⟨"省和具备条件的设区的市、县（市、区）人民政府", .stated, "", .establish, none, "科技成果转化项目投资风险的财政有限补偿制度"⟩
theorem rule_71bf86719977_34 (e : Evidence) :
    review check_71bf86719977_34 e = .matched ↔ confirmed check_71bf86719977_34 e :=
  matched_iff check_71bf86719977_34 e
example : tests check_71bf86719977_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三十二条（节选）　本省实行绿色建筑评价标识制度，
制度运行与推行核对
-/
def check_a3771ea957b4_32 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "绿色建筑评价标识制度"⟩
theorem rule_a3771ea957b4_32 (e : Evidence) :
    review check_a3771ea957b4_32 e = .matched ↔ confirmed check_a3771ea957b4_32 e :=
  matched_iff check_a3771ea957b4_32 e
example : tests check_a3771ea957b4_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第二十七条（节选）　农村集体经济组织实行集体资产公开制度。
制度运行与推行核对
-/
def check_42084d06dd79_27 : Rule :=
  ⟨"农村集体经济", .stated, "组织", .operate, none, "集体资产公开制度"⟩
theorem rule_42084d06dd79_27 (e : Evidence) :
    review check_42084d06dd79_27 e = .matched ↔ confirmed check_42084d06dd79_27 e :=
  matched_iff check_42084d06dd79_27 e
example : tests check_42084d06dd79_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第十六条（节选）　生产建设项目应当实行节能、节水、节地、资源综合利用等资源消耗指标管理。
制度运行与推行核对
-/
def check_7403c2f65118_16 : Rule :=
  ⟨"生产建设项目", .duty, "", .operate, none, "节能、节水、节地、资源综合利用等资源消耗指标管理"⟩
theorem rule_7403c2f65118_16 (e : Evidence) :
    review check_7403c2f65118_16 e = .matched ↔ confirmed check_7403c2f65118_16 e :=
  matched_iff check_7403c2f65118_16 e
example : tests check_7403c2f65118_16 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第三十条（节选）　本省建立哲学社会科学统计调查制度，
制度建设动作核对
-/
def check_c6ceb3512dff_30 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "哲学社会科学统计调查制度"⟩
theorem rule_c6ceb3512dff_30 (e : Evidence) :
    review check_c6ceb3512dff_30 e = .matched ↔ confirmed check_c6ceb3512dff_30 e :=
  matched_iff check_c6ceb3512dff_30 e
example : tests check_c6ceb3512dff_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第九条（节选）　本省建立国土空间规划体系。
制度建设动作核对
-/
def check_ee9f3207d4c1_9 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "国土空间规划体系"⟩
theorem rule_ee9f3207d4c1_9 (e : Evidence) :
    review check_ee9f3207d4c1_9 e = .matched ↔ confirmed check_ee9f3207d4c1_9 e :=
  matched_iff check_ee9f3207d4c1_9 e
example : tests check_ee9f3207d4c1_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
