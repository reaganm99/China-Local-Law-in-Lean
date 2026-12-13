import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十二条（节选）　在扬州古城内从事经营的单位和个人，应当按照扬州古城产业政策和布局规划，在指定地点和范围内从事经营活动。
明列依据与办理记录核对
-/
def check_234192e19514_42 : Rule :=
  ⟨"在扬州古城内从事经营的单位和个人，", .duty, .plan, "按照扬州古城产业政策和布局规划", "在指定地点和范围内从事经营活动"⟩
theorem rule_234192e19514_42 (e : Evidence) :
    review check_234192e19514_42 e = .matched ↔ confirmed check_234192e19514_42 e :=
  matched_iff check_234192e19514_42 e
example : tests check_234192e19514_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十八条（节选）　公园名称依照地名管理规定确定。
明列依据与办理记录核对
-/
def check_8f2a63b7cb35_18 : Rule :=
  ⟨"公园名称", .record, .rule, "依照地名管理规定", "确定"⟩
theorem rule_8f2a63b7cb35_18 (e : Evidence) :
    review check_8f2a63b7cb35_18 e = .matched ↔ confirmed check_8f2a63b7cb35_18 e :=
  matched_iff check_8f2a63b7cb35_18 e
example : tests check_8f2a63b7cb35_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第五条（节选）　市、县（市、区）人民政府其他相关部门和扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会，按照各自职责做好农贸市场监督管理工作。
明列依据与办理记录核对
-/
def check_033bdbfc7ceb_5 : Rule :=
  ⟨"市、县（市、区）人民政府其他相关部门和扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈—瘦西湖风景名胜区管理委员会，", .record, .division, "按照各自职责", "做好农贸市场监督管理工作"⟩
theorem rule_033bdbfc7ceb_5 (e : Evidence) :
    review check_033bdbfc7ceb_5 e = .matched ↔ confirmed check_033bdbfc7ceb_5 e :=
  matched_iff check_033bdbfc7ceb_5 e
example : tests check_033bdbfc7ceb_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十六条（节选）　列入立法规划、立法计划的地方性法规一般由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_3416fc61315e_16 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规一般由市人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_3416fc61315e_16 (e : Evidence) :
    review check_3416fc61315e_16 e = .matched ↔ confirmed check_3416fc61315e_16 e :=
  matched_iff check_3416fc61315e_16 e
example : tests check_3416fc61315e_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第五十条（节选）　居民家庭生活以外的食品加工、餐饮服务、集体供餐等活动中产生的厨余垃圾，按照国家和省有关餐厨废弃物的规定管理。
明列依据与办理记录核对
-/
def check_de53272b50a8_50 : Rule :=
  ⟨"居民家庭生活以外的食品加工、餐饮服务、集体供餐等活动中产生的厨余垃圾，", .record, .rule, "按照国家和省有关餐厨废弃物的规定", "管理"⟩
theorem rule_de53272b50a8_50 (e : Evidence) :
    review check_de53272b50a8_50 e = .matched ↔ confirmed check_de53272b50a8_50 e :=
  matched_iff check_de53272b50a8_50 e
example : tests check_de53272b50a8_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
