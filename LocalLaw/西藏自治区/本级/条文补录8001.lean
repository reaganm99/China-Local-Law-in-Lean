import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三十一条（节选）　除法律法规另有规定外，行业协会商会不得强制或者变相强制市场主体入会或者退会，不得强制市场主体开展认证、培训等，不得以评比、表彰等名义违规收费、擅自设立收费项目、提高收费标准，不得干扰市场主体正常生产经营活动或者损害市场主体合法权益。
另有规定例外核对
-/
def check_dcc6233eef38_31 : Rule :=
  ⟨"除", "法律法规另有规定", "外，行业协会商会不得强制或者变相强制市场主体入会或者退会，不得强制市场主体开展认证、培训等，不得以评比、表彰等名义违规收费、擅自设立收费项目、提高收费标准，不得干扰市场主体正常生产经营活动或者损害市场主体合法权益", .law, [.regulation], false⟩
theorem rule_dcc6233eef38_31 (e : Evidence) :
    review check_dcc6233eef38_31 e = branch check_dcc6233eef38_31 ↔ matched check_dcc6233eef38_31 e :=
  branch_iff check_dcc6233eef38_31 e
example : tests check_dcc6233eef38_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规已有处罚规定的从其规定。
另有规定援引核对
-/
def check_f0133d5db50e_50 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处罚规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_f0133d5db50e_50 (e : Evidence) :
    review check_f0133d5db50e_50 e = branch check_f0133d5db50e_50 ↔ matched check_f0133d5db50e_50 e :=
  branch_iff check_f0133d5db50e_50 e
example : tests check_f0133d5db50e_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十三条（节选）　承包方享有林地承包经营权和承包林地上的林木所有权，合同另有约定的从其约定。
另有约定援引核对
-/
def check_e48b5233847f_33 : Rule :=
  ⟨"承包方享有林地承包经营权和承包林地上的林木所有权，", "合同另有约定", "的从其约定", .agreement, [], true⟩
theorem rule_e48b5233847f_33 (e : Evidence) :
    review check_e48b5233847f_33 e = branch check_e48b5233847f_33 ↔ matched check_e48b5233847f_33 e :=
  branch_iff check_e48b5233847f_33 e
example : tests check_e48b5233847f_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二十四条（节选）　种子生产经营者应当依法取得种子生产经营许可证，法律另有规定的除外。
另有规定例外核对
-/
def check_ff32757226c4_24 : Rule :=
  ⟨"种子生产经营者应当依法取得种子生产经营许可证，", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_ff32757226c4_24 (e : Evidence) :
    review check_ff32757226c4_24 e = branch check_ff32757226c4_24 ↔ matched check_ff32757226c4_24 e :=
  branch_iff check_ff32757226c4_24 e
example : tests check_ff32757226c4_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_35d7427320a8_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_35d7427320a8_2 (e : Evidence) :
    review check_35d7427320a8_2 e = branch check_35d7427320a8_2 ↔ matched check_35d7427320a8_2 e :=
  branch_iff check_35d7427320a8_2 e
example : tests check_35d7427320a8_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十二条（节选）　禁止在荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_8d22e6f31869_32 : Rule :=
  ⟨"禁止在荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原以及生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_8d22e6f31869_32 (e : Evidence) :
    review check_8d22e6f31869_32 e = branch check_8d22e6f31869_32 ↔ matched check_8d22e6f31869_32 e :=
  branch_iff check_8d22e6f31869_32 e
example : tests check_8d22e6f31869_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十四条（节选）　国有旅游资源的所有权、经营权可以分离，法律法规另有规定的除外。
另有规定例外核对
-/
def check_88912db05c36_34 : Rule :=
  ⟨"国有旅游资源的所有权、经营权可以分离，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_88912db05c36_34 (e : Evidence) :
    review check_88912db05c36_34 e = branch check_88912db05c36_34 ↔ matched check_88912db05c36_34 e :=
  branch_iff check_88912db05c36_34 e
example : tests check_88912db05c36_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第三十四条（节选）　法律法规对涉案财物价格认定违法行为已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_d7f4c34d8333_34 : Rule :=
  ⟨"", "法律法规对涉案财物价格认定违法行为已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_d7f4c34d8333_34 (e : Evidence) :
    review check_d7f4c34d8333_34 e = branch check_d7f4c34d8333_34 ↔ matched check_d7f4c34d8333_34 e :=
  branch_iff check_d7f4c34d8333_34 e
example : tests check_d7f4c34d8333_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第十六条（节选）　法律、法规、规章对行政执法证件另有规定的，从其规定。
另有规定援引核对
-/
def check_d6e4d08b4c84_16 : Rule :=
  ⟨"", "法律、法规、规章对行政执法证件另有规定", "的，从其规定", .law, [.regulation, .rules], true⟩
theorem rule_d6e4d08b4c84_16 (e : Evidence) :
    review check_d6e4d08b4c84_16 e = branch check_d6e4d08b4c84_16 ↔ matched check_d6e4d08b4c84_16 e :=
  branch_iff check_d6e4d08b4c84_16 e
example : tests check_d6e4d08b4c84_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四条（节选）　除法律另有规定外，任何单位、组织或个人不得以任何理由侵犯公民的通信自由和通信秘密。
另有规定例外核对
-/
def check_c351da1cef2c_4 : Rule :=
  ⟨"除", "法律另有规定", "外，任何单位、组织或个人不得以任何理由侵犯公民的通信自由和通信秘密", .law, [], false⟩
theorem rule_c351da1cef2c_4 (e : Evidence) :
    review check_c351da1cef2c_4 e = branch check_c351da1cef2c_4 ↔ matched check_c351da1cef2c_4 e :=
  branch_iff check_c351da1cef2c_4 e
example : tests check_c351da1cef2c_4 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
