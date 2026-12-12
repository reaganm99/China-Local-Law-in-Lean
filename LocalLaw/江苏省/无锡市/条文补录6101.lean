import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三条（节选）　本条例所称地名，是指用作标示方位、地域范围的地理实体名称，范围包括：（一）山、湖、江、河、湾等自然地理实体名称；（二）行政区划名称和建制村、社区等区域名称；
列举前两项归类核对
-/
def check_38bfce2b8504_3 : Rule :=
  ⟨"本条例所称地名，是指用作标示方位、地域范围的地理实体名称，范围包括", .member, "山、湖、江、河、湾等自然地理实体名称", "行政区划名称和建制村、社区等区域名称"⟩
theorem rule_38bfce2b8504_3 (e : Evidence) (i : Position) :
    review check_38bfce2b8504_3 e i = .listed ↔
    e.applies check_38bfce2b8504_3 i (words check_38bfce2b8504_3 i) = .yes ∧
    e.fact check_38bfce2b8504_3 i (words check_38bfce2b8504_3 i) = .yes :=
  positive_iff check_38bfce2b8504_3 e i
example : tests check_38bfce2b8504_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十八条（节选）　见义勇为基金来源包括：（一）政府财政拨款；（二）自然人、法人或者其他组织自愿捐赠；
列举前两项归类核对
-/
def check_58f8394d5e5b_48 : Rule :=
  ⟨"见义勇为基金来源包括", .member, "政府财政拨款", "自然人、法人或者其他组织自愿捐赠"⟩
theorem rule_58f8394d5e5b_48 (e : Evidence) (i : Position) :
    review check_58f8394d5e5b_48 e i = .listed ↔
    e.applies check_58f8394d5e5b_48 i (words check_58f8394d5e5b_48 i) = .yes ∧
    e.fact check_58f8394d5e5b_48 i (words check_58f8394d5e5b_48 i) = .yes :=
  positive_iff check_58f8394d5e5b_48 e i
example : tests check_58f8394d5e5b_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十一条（节选）　居家养老服务包括下列内容：（一）助餐、助浴、助洁、助行、助急、日间照料、短期托养、代购代缴等生活照料服务；（二）健康管理、康复护理、家庭病床、健康指导、安宁疗护等健康照护服务；
列举前两项归类核对
-/
def check_61d4f2868fa2_21 : Rule :=
  ⟨"居家养老服务包括下列内容", .member, "助餐、助浴、助洁、助行、助急、日间照料、短期托养、代购代缴等生活照料服务", "健康管理、康复护理、家庭病床、健康指导、安宁疗护等健康照护服务"⟩
theorem rule_61d4f2868fa2_21 (e : Evidence) (i : Position) :
    review check_61d4f2868fa2_21 e i = .listed ↔
    e.applies check_61d4f2868fa2_21 i (words check_61d4f2868fa2_21 i) = .yes ∧
    e.fact check_61d4f2868fa2_21 i (words check_61d4f2868fa2_21 i) = .yes :=
  positive_iff check_61d4f2868fa2_21 e i
example : tests check_61d4f2868fa2_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十六条（节选）　建设工程质量监督管理包括下列内容：（一）检查有关法律、法规和工程建设强制性标准执行情况；（二）抽查涉及建设工程主体结构安全和主要使用功能的工程实体质量；
列举前两项归类核对
-/
def check_baea46f1855e_56 : Rule :=
  ⟨"建设工程质量监督管理包括下列内容", .member, "检查有关法律、法规和工程建设强制性标准执行情况", "抽查涉及建设工程主体结构安全和主要使用功能的工程实体质量"⟩
theorem rule_baea46f1855e_56 (e : Evidence) (i : Position) :
    review check_baea46f1855e_56 e i = .listed ↔
    e.applies check_baea46f1855e_56 i (words check_baea46f1855e_56 i) = .yes ∧
    e.fact check_baea46f1855e_56 i (words check_baea46f1855e_56 i) = .yes :=
  positive_iff check_baea46f1855e_56 e i
example : tests check_baea46f1855e_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第六十二条（节选）　下列信息应当向社会公开：（一）建设工程质量相关法律、法规和工作流程、办事指南；（二）建设工程有关单位的诚信情况；
列举前两项分别核对
-/
def check_baea46f1855e_62 : Rule :=
  ⟨"下列信息应当向社会公开", .must, "建设工程质量相关法律、法规和工作流程、办事指南", "建设工程有关单位的诚信情况"⟩
theorem rule_baea46f1855e_62 (e : Evidence) (i : Position) :
    review check_baea46f1855e_62 e i = .fulfilled ↔
    e.applies check_baea46f1855e_62 i (words check_baea46f1855e_62 i) = .yes ∧
    e.fact check_baea46f1855e_62 i (words check_baea46f1855e_62 i) = .yes :=
  positive_iff check_baea46f1855e_62 e i
example : tests check_baea46f1855e_62 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第四十七条（节选）　市场监督管理部门应当对下列电梯实施重点安全监督检查：（一）公众聚集场所使用的电梯；（二）近二年发生过事故的电梯；
列举前两项分别核对
-/
def check_899c1a097606_47 : Rule :=
  ⟨"市场监督管理部门应当对下列电梯实施重点安全监督检查", .must, "公众聚集场所使用的电梯", "近二年发生过事故的电梯"⟩
theorem rule_899c1a097606_47 (e : Evidence) (i : Position) :
    review check_899c1a097606_47 e i = .fulfilled ↔
    e.applies check_899c1a097606_47 i (words check_899c1a097606_47 i) = .yes ∧
    e.fact check_899c1a097606_47 i (words check_899c1a097606_47 i) = .yes :=
  positive_iff check_899c1a097606_47 e i
example : tests check_899c1a097606_47 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
