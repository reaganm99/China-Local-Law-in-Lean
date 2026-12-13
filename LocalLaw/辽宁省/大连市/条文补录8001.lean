import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十条（节选）　法律、法规对报送期限有规定的，从其规定。
另有规定援引核对
-/
def check_99d4e1d7223e_10 : Rule :=
  ⟨"", "法律、法规对报送期限有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_99d4e1d7223e_10 (e : Evidence) :
    review check_99d4e1d7223e_10 e = branch check_99d4e1d7223e_10 ↔ matched check_99d4e1d7223e_10 e :=
  branch_iff check_99d4e1d7223e_10 e
example : tests check_99d4e1d7223e_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第二十一条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_ba7d9dd75abb_21 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_ba7d9dd75abb_21 (e : Evidence) :
    review check_ba7d9dd75abb_21 e = branch check_ba7d9dd75abb_21 ↔ matched check_ba7d9dd75abb_21 e :=
  branch_iff check_ba7d9dd75abb_21 e
example : tests check_ba7d9dd75abb_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十四条（节选）　国家和省另有规定的从其规定。
另有规定援引核对
-/
def check_a10de80f26eb_44 : Rule :=
  ⟨"", "国家和省另有规定", "的从其规定", .stateProvince, [], true⟩
theorem rule_a10de80f26eb_44 (e : Evidence) :
    review check_a10de80f26eb_44 e = branch check_a10de80f26eb_44 ↔ matched check_a10de80f26eb_44 e :=
  branch_iff check_a10de80f26eb_44 e
example : tests check_a10de80f26eb_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_a35407d43299_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a35407d43299_2 (e : Evidence) :
    review check_a35407d43299_2 e = branch check_a35407d43299_2 ↔ matched check_a35407d43299_2 e :=
  branch_iff check_a35407d43299_2 e
example : tests check_a35407d43299_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第十九条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_e2dbbb55ca39_19 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_e2dbbb55ca39_19 (e : Evidence) :
    review check_e2dbbb55ca39_19 e = branch check_e2dbbb55ca39_19 ↔ matched check_e2dbbb55ca39_19 e :=
  branch_iff check_e2dbbb55ca39_19 e
example : tests check_e2dbbb55ca39_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十七条（节选）　市场信用信息提供主体采集自然人信息的，应当经被采集人本人同意并约定用途，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_d15e3820234d_17 : Rule :=
  ⟨"市场信用信息提供主体采集自然人信息的，应当经被采集人本人同意并约定用途，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_d15e3820234d_17 (e : Evidence) :
    review check_d15e3820234d_17 e = branch check_d15e3820234d_17 ↔ matched check_d15e3820234d_17 e :=
  branch_iff check_d15e3820234d_17 e
example : tests check_d15e3820234d_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十五条（节选）　失信信息披露期限届满后应当及时停止披露，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_d15e3820234d_35 : Rule :=
  ⟨"失信信息披露期限届满后应当及时停止披露，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d15e3820234d_35 (e : Evidence) :
    review check_d15e3820234d_35 e = branch check_d15e3820234d_35 ↔ matched check_d15e3820234d_35 e :=
  branch_iff check_d15e3820234d_35 e
example : tests check_d15e3820234d_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十三条（节选）　除法律法规另有规定外，应当开放本市公共机构、公共场所、公共设施，为通信基础设施建设提供进场、用电等便利条件。
另有规定例外核对
-/
def check_b27b22a96bca_13 : Rule :=
  ⟨"除", "法律法规另有规定", "外，应当开放本市公共机构、公共场所、公共设施，为通信基础设施建设提供进场、用电等便利条件", .law, [.regulation], false⟩
theorem rule_b27b22a96bca_13 (e : Evidence) :
    review check_b27b22a96bca_13 e = branch check_b27b22a96bca_13 ↔ matched check_b27b22a96bca_13 e :=
  branch_iff check_b27b22a96bca_13 e
example : tests check_b27b22a96bca_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第二十二条（节选）　除法律另有规定外，邮政企业及其从业人员不得将经营过程中获悉的寄件人、收件人的名址、证件号码、电话号码及服务内容、数量、时间等信息提供给任何组织或者个人。
另有规定例外核对
-/
def check_282d85aeb833_22 : Rule :=
  ⟨"除", "法律另有规定", "外，邮政企业及其从业人员不得将经营过程中获悉的寄件人、收件人的名址、证件号码、电话号码及服务内容、数量、时间等信息提供给任何组织或者个人", .law, [], false⟩
theorem rule_282d85aeb833_22 (e : Evidence) :
    review check_282d85aeb833_22 e = branch check_282d85aeb833_22 ↔ matched check_282d85aeb833_22 e :=
  branch_iff check_282d85aeb833_22 e
example : tests check_282d85aeb833_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
