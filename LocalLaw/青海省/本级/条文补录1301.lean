import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第三十六条（节选）　不得擅自提高价格主管部门确定的门票价格和其他收费标准。
擅自行为限制
-/
def check_ca7e241896f9_36 : Rule := ⟨.unilateral, "", "擅自", "提高价格主管部门确定的门票价格和其他收费标准"⟩
theorem rule_ca7e241896f9_36 (e : Evidence) :
    review check_ca7e241896f9_36 e = .conflict ↔ conflictFacts check_ca7e241896f9_36 e :=
  conflict_iff check_ca7e241896f9_36 e
example : tests check_ca7e241896f9_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十四条（节选）　禁止在流域内兴建高耗水项目。
直接禁止行为
-/
def check_4ca40e61779d_14 : Rule := ⟨.direct, "", "", "在流域内兴建高耗水项目"⟩
theorem rule_4ca40e61779d_14 (e : Evidence) :
    review check_4ca40e61779d_14 e = .conflict ↔ conflictFacts check_4ca40e61779d_14 e :=
  conflict_iff check_4ca40e61779d_14 e
example : tests check_4ca40e61779d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十一条（节选）　禁止开垦草原。
直接禁止行为
-/
def check_4ca40e61779d_21 : Rule := ⟨.direct, "", "", "开垦草原"⟩
theorem rule_4ca40e61779d_21 (e : Evidence) :
    review check_4ca40e61779d_21 e = .conflict ↔ conflictFacts check_4ca40e61779d_21 e :=
  conflict_iff check_4ca40e61779d_21 e
example : tests check_4ca40e61779d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二十五条（节选）　禁止任何单位和个人破坏珍贵、濒危陆生野生动物和水生生物的生息繁衍场所。
直接禁止行为
-/
def check_4ca40e61779d_25 : Rule := ⟨.direct, "", "", "任何单位和个人破坏珍贵、濒危陆生野生动物和水生生物的生息繁衍场所"⟩
theorem rule_4ca40e61779d_25 (e : Evidence) :
    review check_4ca40e61779d_25 e = .conflict ↔ conflictFacts check_4ca40e61779d_25 e :=
  conflict_iff check_4ca40e61779d_25 e
example : tests check_4ca40e61779d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第七条（节选）　双方协商代表不得相互兼任。
直接禁止行为
-/
def check_2e4dd505878b_7 : Rule := ⟨.direct, "双方协商代表", "", "相互兼任"⟩
theorem rule_2e4dd505878b_7 (e : Evidence) :
    review check_2e4dd505878b_7 e = .conflict ↔ conflictFacts check_2e4dd505878b_7 e :=
  conflict_iff check_2e4dd505878b_7 e
example : tests check_2e4dd505878b_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十四条（节选）　企业高级管理人员不得兼任职工董事、职工监事。
直接禁止行为
-/
def check_33061315807e_34 : Rule := ⟨.direct, "企业高级管理人员", "", "兼任职工董事、职工监事"⟩
theorem rule_33061315807e_34 (e : Evidence) :
    review check_33061315807e_34 e = .conflict ↔ conflictFacts check_33061315807e_34 e :=
  conflict_iff check_33061315807e_34 e
example : tests check_33061315807e_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第四十条（节选）　开展中小企业发展环境评估，不得影响中小企业正常生产经营活动或者增加中小企业负担。
直接禁止行为
-/
def check_a8c0584e3717_40 : Rule := ⟨.direct, "开展中小企业发展环境评估，", "", "影响中小企业正常生产经营活动或者增加中小企业负担"⟩
theorem rule_a8c0584e3717_40 (e : Evidence) :
    review check_a8c0584e3717_40 e = .conflict ↔ conflictFacts check_a8c0584e3717_40 e :=
  conflict_iff check_a8c0584e3717_40 e
example : tests check_a8c0584e3717_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第二十七条（节选）　任何组织和个人不得散布不利于民族团结的言论；
直接禁止行为
-/
def check_6692b44af5fb_27 : Rule := ⟨.direct, "任何组织和个人", "", "散布不利于民族团结的言论"⟩
theorem rule_6692b44af5fb_27 (e : Evidence) :
    review check_6692b44af5fb_27 e = .conflict ↔ conflictFacts check_6692b44af5fb_27 e :=
  conflict_iff check_6692b44af5fb_27 e
example : tests check_6692b44af5fb_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十条（节选）　公安机关所属各警种、单位和基层所队不得自行招聘辅警。
直接禁止行为
-/
def check_8259e09b21f0_10 : Rule := ⟨.direct, "公安机关所属各警种、单位和基层所队", "", "自行招聘辅警"⟩
theorem rule_8259e09b21f0_10 (e : Evidence) :
    review check_8259e09b21f0_10 e = .conflict ↔ conflictFacts check_8259e09b21f0_10 e :=
  conflict_iff check_8259e09b21f0_10 e
example : tests check_8259e09b21f0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十七条（节选）　辅警不得单独执法或者以个人名义执法。
直接禁止行为
-/
def check_8259e09b21f0_17 : Rule := ⟨.direct, "辅警", "", "单独执法或者以个人名义执法"⟩
theorem rule_8259e09b21f0_17 (e : Evidence) :
    review check_8259e09b21f0_17 e = .conflict ↔ conflictFacts check_8259e09b21f0_17 e :=
  conflict_iff check_8259e09b21f0_17 e
example : tests check_8259e09b21f0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十七条（节选）　超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准的车辆，不得在公路上行驶。
直接禁止行为
-/
def check_15f3f914075c_27 : Rule := ⟨.direct, "超过公路、公路桥梁、公路隧道限载、限高、限宽、限长标准的车辆，", "", "在公路上行驶"⟩
theorem rule_15f3f914075c_27 (e : Evidence) :
    review check_15f3f914075c_27 e = .conflict ↔ conflictFacts check_15f3f914075c_27 e :=
  conflict_iff check_15f3f914075c_27 e
example : tests check_15f3f914075c_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第十条（节选）　禁止生产、销售不符合国家技术规范强制性要求的农业机械产品。
直接禁止行为
-/
def check_1da674b2f354_10 : Rule := ⟨.direct, "", "", "生产、销售不符合国家技术规范强制性要求的农业机械产品"⟩
theorem rule_1da674b2f354_10 (e : Evidence) :
    review check_1da674b2f354_10 e = .conflict ↔ conflictFacts check_1da674b2f354_10 e :=
  conflict_iff check_1da674b2f354_10 e
example : tests check_1da674b2f354_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十一条（节选）　司法鉴定机构和司法鉴定人依法开展司法鉴定活动受法律保护，任何组织和个人不得非法干预。
直接禁止行为
-/
def check_10e746c3e530_11 : Rule := ⟨.direct, "司法鉴定机构和司法鉴定人依法开展司法鉴定活动受法律保护，任何组织和个人", "", "非法干预"⟩
theorem rule_10e746c3e530_11 (e : Evidence) :
    review check_10e746c3e530_11 e = .conflict ↔ conflictFacts check_10e746c3e530_11 e :=
  conflict_iff check_10e746c3e530_11 e
example : tests check_10e746c3e530_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十八条（节选）　司法鉴定许可证、司法鉴定人执业证不得出借、出租、涂改、转让。
直接禁止行为
-/
def check_10e746c3e530_18 : Rule := ⟨.direct, "司法鉴定许可证、司法鉴定人执业证", "", "出借、出租、涂改、转让"⟩
theorem rule_10e746c3e530_18 (e : Evidence) :
    review check_10e746c3e530_18 e = .conflict ↔ conflictFacts check_10e746c3e530_18 e :=
  conflict_iff check_10e746c3e530_18 e
example : tests check_10e746c3e530_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第三十条（节选）　司法鉴定机构统一受理司法鉴定委托，司法鉴定人不得私自接受司法鉴定委托。
直接禁止行为
-/
def check_10e746c3e530_30 : Rule := ⟨.direct, "司法鉴定机构统一受理司法鉴定委托，司法鉴定人", "", "私自接受司法鉴定委托"⟩
theorem rule_10e746c3e530_30 (e : Evidence) :
    review check_10e746c3e530_30 e = .conflict ↔ conflictFacts check_10e746c3e530_30 e :=
  conflict_iff check_10e746c3e530_30 e
example : tests check_10e746c3e530_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第十条（节选）　国土空间规划体系之外不得另设其他空间规划。
直接禁止行为
-/
def check_97e01ac587f5_10 : Rule := ⟨.direct, "国土空间规划体系之外", "", "另设其他空间规划"⟩
theorem rule_97e01ac587f5_10 (e : Evidence) :
    review check_97e01ac587f5_10 e = .conflict ↔ conflictFacts check_97e01ac587f5_10 e :=
  conflict_iff check_97e01ac587f5_10 e
example : tests check_97e01ac587f5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十七条（节选）　禁止通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监督管理的方式排放大气污染物。
直接禁止行为
-/
def check_938f4dc14bcd_17 : Rule := ⟨.direct, "", "", "通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监督管理的方式排放大气污染物"⟩
theorem rule_938f4dc14bcd_17 (e : Evidence) :
    review check_938f4dc14bcd_17 e = .conflict ↔ conflictFacts check_938f4dc14bcd_17 e :=
  conflict_iff check_938f4dc14bcd_17 e
example : tests check_938f4dc14bcd_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十条（节选）　不得生产、进口、销售、使用不符合规定标准或者要求的锅炉。
直接禁止行为
-/
def check_938f4dc14bcd_30 : Rule := ⟨.direct, "", "", "生产、进口、销售、使用不符合规定标准或者要求的锅炉"⟩
theorem rule_938f4dc14bcd_30 (e : Evidence) :
    review check_938f4dc14bcd_30 e = .conflict ↔ conflictFacts check_938f4dc14bcd_30 e :=
  conflict_iff check_938f4dc14bcd_30 e
example : tests check_938f4dc14bcd_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十二条（节选）　禁止在城镇居民生活区内新建向大气排放汞、铅、砷、氟、氯等有毒有害物质和恶臭气体的工业生产企业建设项目；
直接禁止行为
-/
def check_938f4dc14bcd_32 : Rule := ⟨.direct, "", "", "在城镇居民生活区内新建向大气排放汞、铅、砷、氟、氯等有毒有害物质和恶臭气体的工业生产企业建设项目"⟩
theorem rule_938f4dc14bcd_32 (e : Evidence) :
    review check_938f4dc14bcd_32 e = .conflict ↔ conflictFacts check_938f4dc14bcd_32 e :=
  conflict_iff check_938f4dc14bcd_32 e
example : tests check_938f4dc14bcd_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三十六条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾和其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_938f4dc14bcd_36 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾和其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_938f4dc14bcd_36 (e : Evidence) :
    review check_938f4dc14bcd_36 e = .conflict ↔ conflictFacts check_938f4dc14bcd_36 e :=
  conflict_iff check_938f4dc14bcd_36 e
example : tests check_938f4dc14bcd_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三十六条（节选）　严禁使用非法改装、报废、安全设施不全、不符合机动车国家安全技术标准等存在事故隐患的车辆从事道路运输。
直接禁止行为
-/
def check_4a0c77326696_36 : Rule := ⟨.direct, "", "", "使用非法改装、报废、安全设施不全、不符合机动车国家安全技术标准等存在事故隐患的车辆从事道路运输"⟩
theorem rule_4a0c77326696_36 (e : Evidence) :
    review check_4a0c77326696_36 e = .conflict ↔ conflictFacts check_4a0c77326696_36 e :=
  conflict_iff check_4a0c77326696_36 e
example : tests check_4a0c77326696_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第二十七条（节选）　宗教团体、寺观教堂以外的组织及个人不得修建大型露天宗教造像。
直接禁止行为
-/
def check_f3c20823b84a_27 : Rule := ⟨.direct, "宗教团体、寺观教堂以外的组织及个人", "", "修建大型露天宗教造像"⟩
theorem rule_f3c20823b84a_27 (e : Evidence) :
    review check_f3c20823b84a_27 e = .conflict ↔ conflictFacts check_f3c20823b84a_27 e :=
  conflict_iff check_f3c20823b84a_27 e
example : tests check_f3c20823b84a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第二十八条（节选）　宗教活动场所不得以教派、门宦、人名等冠名。
直接禁止行为
-/
def check_f3c20823b84a_28 : Rule := ⟨.direct, "宗教活动场所", "", "以教派、门宦、人名等冠名"⟩
theorem rule_f3c20823b84a_28 (e : Evidence) :
    review check_f3c20823b84a_28 e = .conflict ↔ conflictFacts check_f3c20823b84a_28 e :=
  conflict_iff check_f3c20823b84a_28 e
example : tests check_f3c20823b84a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十条（节选）　其他任何组织或者个人不得组织朝觐活动。
直接禁止行为
-/
def check_f3c20823b84a_50 : Rule := ⟨.direct, "其他任何组织或者个人", "", "组织朝觐活动"⟩
theorem rule_f3c20823b84a_50 (e : Evidence) :
    review check_f3c20823b84a_50 e = .conflict ↔ conflictFacts check_f3c20823b84a_50 e :=
  conflict_iff check_f3c20823b84a_50 e
example : tests check_f3c20823b84a_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十五条（节选）　宗教团体、宗教院校和宗教活动场所以外的组织和个人，不得以宗教名义组织开展放生活动。
直接禁止行为
-/
def check_f3c20823b84a_55 : Rule := ⟨.direct, "宗教团体、宗教院校和宗教活动场所以外的组织和个人，", "", "以宗教名义组织开展放生活动"⟩
theorem rule_f3c20823b84a_55 (e : Evidence) :
    review check_f3c20823b84a_55 e = .conflict ↔ conflictFacts check_f3c20823b84a_55 e :=
  conflict_iff check_f3c20823b84a_55 e
example : tests check_f3c20823b84a_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第十六条（节选）　产品质量监督抽查，不得向被检查者收取费用。
直接禁止行为
-/
def check_21f017c20b8f_16 : Rule := ⟨.direct, "产品质量监督抽查，", "", "向被检查者收取费用"⟩
theorem rule_21f017c20b8f_16 (e : Evidence) :
    review check_21f017c20b8f_16 e = .conflict ↔ conflictFacts check_21f017c20b8f_16 e :=
  conflict_iff check_21f017c20b8f_16 e
example : tests check_21f017c20b8f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十一条（节选）　公民参加人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_3f133be2ef77_41 : Rule := ⟨.direct, "公民参加人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_3f133be2ef77_41 (e : Evidence) :
    review check_3f133be2ef77_41 e = .conflict ↔ conflictFacts check_3f133be2ef77_41 e :=
  conflict_iff check_3f133be2ef77_41 e
example : tests check_3f133be2ef77_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十七条（节选）　直接选举不得在选举日前进行。
直接禁止行为
-/
def check_3f133be2ef77_47 : Rule := ⟨.direct, "直接选举", "", "在选举日前进行"⟩
theorem rule_3f133be2ef77_47 (e : Evidence) :
    review check_3f133be2ef77_47 e = .conflict ↔ conflictFacts check_3f133be2ef77_47 e :=
  conflict_iff check_3f133be2ef77_47 e
example : tests check_3f133be2ef77_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十九条（节选）　代表候选人的近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_3f133be2ef77_49 : Rule := ⟨.direct, "代表候选人的近亲属", "", "担任监票人、计票人"⟩
theorem rule_3f133be2ef77_49 (e : Evidence) :
    review check_3f133be2ef77_49 e = .conflict ↔ conflictFacts check_3f133be2ef77_49 e :=
  conflict_iff check_3f133be2ef77_49 e
example : tests check_3f133be2ef77_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十一条（节选）　农村土地承包法实施前未预留机动地的，不得再留机动地。
直接禁止行为
-/
def check_3f743455ffc4_21 : Rule := ⟨.direct, "农村土地承包法实施前未预留机动地的，", "", "再留机动地"⟩
theorem rule_3f743455ffc4_21 (e : Evidence) :
    review check_3f743455ffc4_21 e = .conflict ↔ conflictFacts check_3f743455ffc4_21 e :=
  conflict_iff check_3f743455ffc4_21 e
example : tests check_3f743455ffc4_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十六条（节选）　与调查的问题有利害关系的常务委员会组成人员和其他人员不得参加调查委员会。
直接禁止行为
-/
def check_29cdf146ee94_46 : Rule := ⟨.direct, "与调查的问题有利害关系的常务委员会组成人员和其他人员", "", "参加调查委员会"⟩
theorem rule_29cdf146ee94_46 (e : Evidence) :
    review check_29cdf146ee94_46 e = .conflict ↔ conflictFacts check_29cdf146ee94_46 e :=
  conflict_iff check_29cdf146ee94_46 e
example : tests check_29cdf146ee94_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十二条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立城市新区和各类开发区。
直接禁止行为
-/
def check_06da40a84176_22 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立城市新区和各类开发区"⟩
theorem rule_06da40a84176_22 (e : Evidence) :
    review check_06da40a84176_22 e = .conflict ↔ conflictFacts check_06da40a84176_22 e :=
  conflict_iff check_06da40a84176_22 e
example : tests check_06da40a84176_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十八条（节选）　居民委员会的有关决议、决定和居民公约的内容不得与宪法、法律、法规和国家政策相抵触。
直接禁止行为
-/
def check_2e3d8934cd13_18 : Rule := ⟨.direct, "居民委员会的有关决议、决定和居民公约的内容", "", "与宪法、法律、法规和国家政策相抵触"⟩
theorem rule_2e3d8934cd13_18 (e : Evidence) :
    review check_2e3d8934cd13_18 e = .conflict ↔ conflictFacts check_2e3d8934cd13_18 e :=
  conflict_iff check_2e3d8934cd13_18 e
example : tests check_2e3d8934cd13_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十条（节选）　禁止土法炼砷、硫、焦、汞、油、铅、锌及土法选金。
直接禁止行为
-/
def check_3bce4ed058a1_20 : Rule := ⟨.direct, "", "", "土法炼砷、硫、焦、汞、油、铅、锌及土法选金"⟩
theorem rule_3bce4ed058a1_20 (e : Evidence) :
    review check_3bce4ed058a1_20 e = .conflict ↔ conflictFacts check_3bce4ed058a1_20 e :=
  conflict_iff check_3bce4ed058a1_20 e
example : tests check_3bce4ed058a1_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十三条（节选）　禁止在人口集中地区从事经营性的露天喷漆、喷涂、喷砂、制作玻璃钢和机动车磨擦片以及其他对大气散发污染物的作业。
直接禁止行为
-/
def check_3bce4ed058a1_23 : Rule := ⟨.direct, "", "", "在人口集中地区从事经营性的露天喷漆、喷涂、喷砂、制作玻璃钢和机动车磨擦片以及其他对大气散发污染物的作业"⟩
theorem rule_3bce4ed058a1_23 (e : Evidence) :
    review check_3bce4ed058a1_23 e = .conflict ↔ conflictFacts check_3bce4ed058a1_23 e :=
  conflict_iff check_3bce4ed058a1_23 e
example : tests check_3bce4ed058a1_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十条（节选）　用人单位不得安排女职工从事不适合妇女的工作和劳动。
直接禁止行为
-/
def check_dfad5a081c20_20 : Rule := ⟨.direct, "用人单位", "", "安排女职工从事不适合妇女的工作和劳动"⟩
theorem rule_dfad5a081c20_20 (e : Evidence) :
    review check_dfad5a081c20_20 e = .conflict ↔ conflictFacts check_dfad5a081c20_20 e :=
  conflict_iff check_dfad5a081c20_20 e
example : tests check_dfad5a081c20_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十四条（节选）　在婚姻、家庭共有财产关系中，不得以收入少、无收入或者其他理由侵害妇女依法享有的财产权益。
直接禁止行为
-/
def check_dfad5a081c20_24 : Rule := ⟨.direct, "在婚姻、家庭共有财产关系中，", "", "以收入少、无收入或者其他理由侵害妇女依法享有的财产权益"⟩
theorem rule_dfad5a081c20_24 (e : Evidence) :
    review check_dfad5a081c20_24 e = .conflict ↔ conflictFacts check_dfad5a081c20_24 e :=
  conflict_iff check_dfad5a081c20_24 e
example : tests check_dfad5a081c20_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十二条（节选）　任何人不得以生育女婴或者不生育为由迫使妇女离婚。
直接禁止行为
-/
def check_dfad5a081c20_32 : Rule := ⟨.direct, "任何人", "", "以生育女婴或者不生育为由迫使妇女离婚"⟩
theorem rule_dfad5a081c20_32 (e : Evidence) :
    review check_dfad5a081c20_32 e = .conflict ↔ conflictFacts check_dfad5a081c20_32 e :=
  conflict_iff check_dfad5a081c20_32 e
example : tests check_dfad5a081c20_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十五条（节选）　禁止对女性儿童少年实施性侵害。
直接禁止行为
-/
def check_dfad5a081c20_35 : Rule := ⟨.direct, "", "", "对女性儿童少年实施性侵害"⟩
theorem rule_dfad5a081c20_35 (e : Evidence) :
    review check_dfad5a081c20_35 e = .conflict ↔ conflictFacts check_dfad5a081c20_35 e :=
  conflict_iff check_dfad5a081c20_35 e
example : tests check_dfad5a081c20_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十七条（节选）　招标人、项目主管部门等不得要求、强制中标人将中标项目分包给其他关系人。
直接禁止行为
-/
def check_d9776e78a871_27 : Rule := ⟨.direct, "招标人、项目主管部门等", "", "要求、强制中标人将中标项目分包给其他关系人"⟩
theorem rule_d9776e78a871_27 (e : Evidence) :
    review check_d9776e78a871_27 e = .conflict ↔ conflictFacts check_d9776e78a871_27 e :=
  conflict_iff check_d9776e78a871_27 e
example : tests check_d9776e78a871_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十九条（节选）　国有不可移动文物不得转让、抵押。
直接禁止行为
-/
def check_b050fcd417b2_49 : Rule := ⟨.direct, "国有不可移动文物", "", "转让、抵押"⟩
theorem rule_b050fcd417b2_49 (e : Evidence) :
    review check_b050fcd417b2_49 e = .conflict ↔ conflictFacts check_b050fcd417b2_49 e :=
  conflict_iff check_b050fcd417b2_49 e
example : tests check_b050fcd417b2_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第五十一条（节选）　禁止伪造、涂改文物销售标识和文物拍卖批准文件。
直接禁止行为
-/
def check_b050fcd417b2_51 : Rule := ⟨.direct, "", "", "伪造、涂改文物销售标识和文物拍卖批准文件"⟩
theorem rule_b050fcd417b2_51 (e : Evidence) :
    review check_b050fcd417b2_51 e = .conflict ↔ conflictFacts check_b050fcd417b2_51 e :=
  conflict_iff check_b050fcd417b2_51 e
example : tests check_b050fcd417b2_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第八条（节选）　村民委员会主任、副主任以及与其有近亲属关系的人员，不得担任会计、出纳。
直接禁止行为
-/
def check_655de84c6799_8 : Rule := ⟨.direct, "村民委员会主任、副主任以及与其有近亲属关系的人员，", "", "担任会计、出纳"⟩
theorem rule_655de84c6799_8 (e : Evidence) :
    review check_655de84c6799_8 e = .conflict ↔ conflictFacts check_655de84c6799_8 e :=
  conflict_iff check_655de84c6799_8 e
example : tests check_655de84c6799_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十一条（节选）　严禁采用技术手段对胎儿进行非医学需要的性别鉴定。
直接禁止行为
-/
def check_6fb228e6e27c_21 : Rule := ⟨.direct, "", "", "采用技术手段对胎儿进行非医学需要的性别鉴定"⟩
theorem rule_6fb228e6e27c_21 (e : Evidence) :
    review check_6fb228e6e27c_21 e = .conflict ↔ conflictFacts check_6fb228e6e27c_21 e :=
  conflict_iff check_6fb228e6e27c_21 e
example : tests check_6fb228e6e27c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十四条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_c2d07e3a94ca_14 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_c2d07e3a94ca_14 (e : Evidence) :
    review check_c2d07e3a94ca_14 e = .conflict ↔ conflictFacts check_c2d07e3a94ca_14 e :=
  conflict_iff check_c2d07e3a94ca_14 e
example : tests check_c2d07e3a94ca_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第十二条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_df3cae04d503_12 : Rule := ⟨.direct, "任何单位和个人引水、截（蓄）水、排水，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_df3cae04d503_12 (e : Evidence) :
    review check_df3cae04d503_12 e = .conflict ↔ conflictFacts check_df3cae04d503_12 e :=
  conflict_iff check_df3cae04d503_12 e
example : tests check_df3cae04d503_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十五条（节选）　普通地图和非公开出版的地图不得刊登广告。
直接禁止行为
-/
def check_21a7bf31c675_35 : Rule := ⟨.direct, "普通地图和非公开出版的地图", "", "刊登广告"⟩
theorem rule_21a7bf31c675_35 (e : Evidence) :
    review check_21a7bf31c675_35 e = .conflict ↔ conflictFacts check_21a7bf31c675_35 e :=
  conflict_iff check_21a7bf31c675_35 e
example : tests check_21a7bf31c675_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第三十六条（节选）　编制行政区域地图不得进行地理要素的有偿标注。
直接禁止行为
-/
def check_21a7bf31c675_36 : Rule := ⟨.direct, "编制行政区域地图", "", "进行地理要素的有偿标注"⟩
theorem rule_21a7bf31c675_36 (e : Evidence) :
    review check_21a7bf31c675_36 e = .conflict ↔ conflictFacts check_21a7bf31c675_36 e :=
  conflict_iff check_21a7bf31c675_36 e
example : tests check_21a7bf31c675_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十二条（节选）　捕捞许可证由省渔业行政主管部门统一印制，不得翻印、变造、涂改、买卖、出租和转让。
直接禁止行为
-/
def check_a0f29f0a6fec_22 : Rule := ⟨.direct, "捕捞许可证由省渔业行政主管部门统一印制，", "", "翻印、变造、涂改、买卖、出租和转让"⟩
theorem rule_a0f29f0a6fec_22 (e : Evidence) :
    review check_a0f29f0a6fec_22 e = .conflict ↔ conflictFacts check_a0f29f0a6fec_22 e :=
  conflict_iff check_a0f29f0a6fec_22 e
example : tests check_a0f29f0a6fec_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十三条（节选）　机关、团体、部队、学校、厂矿、农牧场等非渔业生产单位和个人不得从事水产资源的捕捞。
直接禁止行为
-/
def check_a0f29f0a6fec_23 : Rule := ⟨.direct, "机关、团体、部队、学校、厂矿、农牧场等非渔业生产单位和个人", "", "从事水产资源的捕捞"⟩
theorem rule_a0f29f0a6fec_23 (e : Evidence) :
    review check_a0f29f0a6fec_23 e = .conflict ↔ conflictFacts check_a0f29f0a6fec_23 e :=
  conflict_iff check_a0f29f0a6fec_23 e
example : tests check_a0f29f0a6fec_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十五条（节选）　禁止炸鱼、毒鱼、电鱼和捕捞川陕哲罗鲑、大鲵、疣螈等国家重点保护水生动物。
直接禁止行为
-/
def check_a0f29f0a6fec_25 : Rule := ⟨.direct, "", "", "炸鱼、毒鱼、电鱼和捕捞川陕哲罗鲑、大鲵、疣螈等国家重点保护水生动物"⟩
theorem rule_a0f29f0a6fec_25 (e : Evidence) :
    review check_a0f29f0a6fec_25 e = .conflict ↔ conflictFacts check_a0f29f0a6fec_25 e :=
  conflict_iff check_a0f29f0a6fec_25 e
example : tests check_a0f29f0a6fec_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十七条（节选）　无偿献血证不得伪造、涂改、买卖、转借或者冒用。
直接禁止行为
-/
def check_cb302f924219_17 : Rule := ⟨.direct, "无偿献血证", "", "伪造、涂改、买卖、转借或者冒用"⟩
theorem rule_cb302f924219_17 (e : Evidence) :
    review check_cb302f924219_17 e = .conflict ↔ conflictFacts check_cb302f924219_17 e :=
  conflict_iff check_cb302f924219_17 e
example : tests check_cb302f924219_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第十八条（节选）　不得安装影响交通技术监控设备正常使用的装置。
直接禁止行为
-/
def check_066e86fbdc3a_18 : Rule := ⟨.direct, "", "", "安装影响交通技术监控设备正常使用的装置"⟩
theorem rule_066e86fbdc3a_18 (e : Evidence) :
    review check_066e86fbdc3a_18 e = .conflict ↔ conflictFacts check_066e86fbdc3a_18 e :=
  conflict_iff check_066e86fbdc3a_18 e
example : tests check_066e86fbdc3a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十九条（节选）　其他任何单位和个人不得设置、移动交通技术监控设备和提示标志。
直接禁止行为
-/
def check_066e86fbdc3a_29 : Rule := ⟨.direct, "其他任何单位和个人", "", "设置、移动交通技术监控设备和提示标志"⟩
theorem rule_066e86fbdc3a_29 (e : Evidence) :
    review check_066e86fbdc3a_29 e = .conflict ↔ conflictFacts check_066e86fbdc3a_29 e :=
  conflict_iff check_066e86fbdc3a_29 e
example : tests check_066e86fbdc3a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十一条（节选）　任何个人或者组织不得在道路停车泊位内设置障碍。
直接禁止行为
-/
def check_066e86fbdc3a_31 : Rule := ⟨.direct, "任何个人或者组织", "", "在道路停车泊位内设置障碍"⟩
theorem rule_066e86fbdc3a_31 (e : Evidence) :
    review check_066e86fbdc3a_31 e = .conflict ↔ conflictFacts check_066e86fbdc3a_31 e :=
  conflict_iff check_066e86fbdc3a_31 e
example : tests check_066e86fbdc3a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十六条（节选）　车辆进出停车场（库）或者道路停车泊位，不得妨碍其他车辆、行人通行。
直接禁止行为
-/
def check_066e86fbdc3a_36 : Rule := ⟨.direct, "车辆进出停车场（库）或者道路停车泊位，", "", "妨碍其他车辆、行人通行"⟩
theorem rule_066e86fbdc3a_36 (e : Evidence) :
    review check_066e86fbdc3a_36 e = .conflict ↔ conflictFacts check_066e86fbdc3a_36 e :=
  conflict_iff check_066e86fbdc3a_36 e
example : tests check_066e86fbdc3a_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第四十一条（节选）　拖拉机不得在大中城市中心城区内的道路行驶。
直接禁止行为
-/
def check_066e86fbdc3a_41 : Rule := ⟨.direct, "拖拉机", "", "在大中城市中心城区内的道路行驶"⟩
theorem rule_066e86fbdc3a_41 (e : Evidence) :
    review check_066e86fbdc3a_41 e = .conflict ↔ conflictFacts check_066e86fbdc3a_41 e :=
  conflict_iff check_066e86fbdc3a_41 e
example : tests check_066e86fbdc3a_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六十条（节选）　公安机关交通管理部门处理交通事故，不得收取事故处理费或者事故抵押金。
直接禁止行为
-/
def check_066e86fbdc3a_60 : Rule := ⟨.direct, "公安机关交通管理部门处理交通事故，", "", "收取事故处理费或者事故抵押金"⟩
theorem rule_066e86fbdc3a_60 (e : Evidence) :
    review check_066e86fbdc3a_60 e = .conflict ↔ conflictFacts check_066e86fbdc3a_60 e :=
  conflict_iff check_066e86fbdc3a_60 e
example : tests check_066e86fbdc3a_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六十三条（节选）　任何单位不得给公安机关交通管理部门下达或者变相下达罚款指标；
直接禁止行为
-/
def check_066e86fbdc3a_63 : Rule := ⟨.direct, "任何单位", "", "给公安机关交通管理部门下达或者变相下达罚款指标"⟩
theorem rule_066e86fbdc3a_63 (e : Evidence) :
    review check_066e86fbdc3a_63 e = .conflict ↔ conflictFacts check_066e86fbdc3a_63 e :=
  conflict_iff check_066e86fbdc3a_63 e
example : tests check_066e86fbdc3a_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十七条（节选）　广告经营者、广告发布者（含广告主）不得为上述产品设计、制作、发布广告。
直接禁止行为
-/
def check_af9bf155eacf_27 : Rule := ⟨.direct, "广告经营者、广告发布者（含广告主）", "", "为上述产品设计、制作、发布广告"⟩
theorem rule_af9bf155eacf_27 (e : Evidence) :
    review check_af9bf155eacf_27 e = .conflict ↔ conflictFacts check_af9bf155eacf_27 e :=
  conflict_iff check_af9bf155eacf_27 e
example : tests check_af9bf155eacf_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第二十一条（节选）　外国人未经主管公安机关批准，不得参加本省公民举行的集会、游行、示威。
须事先取得批准
-/
def check_50a0708a700a_21 : Rule := ⟨.prior .approval, "外国人未经主管公安机关批准，", "未经主管公安机关批准", "参加本省公民举行的集会、游行、示威"⟩
theorem rule_50a0708a700a_21 (e : Evidence) :
    review check_50a0708a700a_21 e = .conflict ↔ conflictFacts check_50a0708a700a_21 e :=
  conflict_iff check_50a0708a700a_21 e
example : tests check_50a0708a700a_21 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十七条（节选）　不得以学生成绩分析为主要内容的家长会代替家庭教育指导工作。
直接禁止行为
-/
def check_640598eb8fb8_27 : Rule := ⟨.direct, "", "", "以学生成绩分析为主要内容的家长会代替家庭教育指导工作"⟩
theorem rule_640598eb8fb8_27 (e : Evidence) :
    review check_640598eb8fb8_27 e = .conflict ↔ conflictFacts check_640598eb8fb8_27 e :=
  conflict_iff check_640598eb8fb8_27 e
example : tests check_640598eb8fb8_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十四条（节选）　实行分包的，分包单位不得再分包。
直接禁止行为
-/
def check_37664d9b87a1_14 : Rule := ⟨.direct, "实行分包的，分包单位", "", "再分包"⟩
theorem rule_37664d9b87a1_14 (e : Evidence) :
    review check_37664d9b87a1_14 e = .conflict ↔ conflictFacts check_37664d9b87a1_14 e :=
  conflict_iff check_37664d9b87a1_14 e
example : tests check_37664d9b87a1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二十四条（节选）　有形建筑市场不得与相关行政管理部门及其所属机构有隶属关系或者利益关系。
直接禁止行为
-/
def check_37664d9b87a1_24 : Rule := ⟨.direct, "有形建筑市场", "", "与相关行政管理部门及其所属机构有隶属关系或者利益关系"⟩
theorem rule_37664d9b87a1_24 (e : Evidence) :
    review check_37664d9b87a1_24 e = .conflict ↔ conflictFacts check_37664d9b87a1_24 e :=
  conflict_iff check_37664d9b87a1_24 e
example : tests check_37664d9b87a1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第十一条（节选）　禁止在树木、电力杆、电讯杆、路灯杆等设施上张贴户外广告。
直接禁止行为
-/
def check_0466b24a3275_11 : Rule := ⟨.direct, "", "", "在树木、电力杆、电讯杆、路灯杆等设施上张贴户外广告"⟩
theorem rule_0466b24a3275_11 (e : Evidence) :
    review check_0466b24a3275_11 e = .conflict ↔ conflictFacts check_0466b24a3275_11 e :=
  conflict_iff check_0466b24a3275_11 e
example : tests check_0466b24a3275_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十六条（节选）　学校和教师不得要求未成年女学生在生理期内参加不适宜的各种活动。
直接禁止行为
-/
def check_d6fcc620bbf9_26 : Rule := ⟨.direct, "学校和教师", "", "要求未成年女学生在生理期内参加不适宜的各种活动"⟩
theorem rule_d6fcc620bbf9_26 (e : Evidence) :
    review check_d6fcc620bbf9_26 e = .conflict ↔ conflictFacts check_d6fcc620bbf9_26 e :=
  conflict_iff check_d6fcc620bbf9_26 e
example : tests check_d6fcc620bbf9_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第十八条（节选）　自荐提名不得委托他人代为报名。
直接禁止行为
-/
def check_a93a589f7836_18 : Rule := ⟨.direct, "自荐提名", "", "委托他人代为报名"⟩
theorem rule_a93a589f7836_18 (e : Evidence) :
    review check_a93a589f7836_18 e = .conflict ↔ conflictFacts check_a93a589f7836_18 e :=
  conflict_iff check_a93a589f7836_18 e
example : tests check_a93a589f7836_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二十五条（节选）　村民委员会正式候选人及其近亲属不得担任验证员、监票员、发（唱）票员、计票员、代书员。
直接禁止行为
-/
def check_a93a589f7836_25 : Rule := ⟨.direct, "村民委员会正式候选人及其近亲属", "", "担任验证员、监票员、发（唱）票员、计票员、代书员"⟩
theorem rule_a93a589f7836_25 (e : Evidence) :
    review check_a93a589f7836_25 e = .conflict ↔ conflictFacts check_a93a589f7836_25 e :=
  conflict_iff check_a93a589f7836_25 e
example : tests check_a93a589f7836_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十五条（节选）　任何单位或者个人使用的无线电台（站）和其他仪器、装置，不得对民用航空无线电专用频率的正常使用产生干扰。
直接禁止行为
-/
def check_a87929740bc3_45 : Rule := ⟨.direct, "任何单位或者个人使用的无线电台（站）和其他仪器、装置，", "", "对民用航空无线电专用频率的正常使用产生干扰"⟩
theorem rule_a87929740bc3_45 (e : Evidence) :
    review check_a87929740bc3_45 e = .conflict ↔ conflictFacts check_a87929740bc3_45 e :=
  conflict_iff check_a87929740bc3_45 e
example : tests check_a87929740bc3_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十八条（节选）　电视气象预报节目中的广告画面不得影响气象预报播出的效果。
直接禁止行为
-/
def check_88d50fc3e043_18 : Rule := ⟨.direct, "电视气象预报节目中的广告画面", "", "影响气象预报播出的效果"⟩
theorem rule_88d50fc3e043_18 (e : Evidence) :
    review check_88d50fc3e043_18 e = .conflict ↔ conflictFacts check_88d50fc3e043_18 e :=
  conflict_iff check_88d50fc3e043_18 e
example : tests check_88d50fc3e043_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十九条（节选）　禁止媒体以任何形式转播、转载其他来源的气象预报。
直接禁止行为
-/
def check_88d50fc3e043_19 : Rule := ⟨.direct, "", "", "媒体以任何形式转播、转载其他来源的气象预报"⟩
theorem rule_88d50fc3e043_19 (e : Evidence) :
    review check_88d50fc3e043_19 e = .conflict ↔ conflictFacts check_88d50fc3e043_19 e :=
  conflict_iff check_88d50fc3e043_19 e
example : tests check_88d50fc3e043_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第三十一条（节选）　县级以上气象主管机构所属气象台站向社会统一发布灾害性天气警报和气象灾害预警信息，其他任何组织或者个人不得向社会发布灾害性天气警报和气象灾害预警信息。
直接禁止行为
-/
def check_6da46b3c6fbf_31 : Rule := ⟨.direct, "县级以上气象主管机构所属气象台站向社会统一发布灾害性天气警报和气象灾害预警信息，其他任何组织或者个人", "", "向社会发布灾害性天气警报和气象灾害预警信息"⟩
theorem rule_6da46b3c6fbf_31 (e : Evidence) :
    review check_6da46b3c6fbf_31 e = .conflict ↔ conflictFacts check_6da46b3c6fbf_31 e :=
  conflict_iff check_6da46b3c6fbf_31 e
example : tests check_6da46b3c6fbf_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十五条（节选）　不得采取避站绕行、短途驳载、使用干扰装置等方式逃避超限检测。
直接禁止行为
-/
def check_673cae17021f_25 : Rule := ⟨.direct, "", "", "采取避站绕行、短途驳载、使用干扰装置等方式逃避超限检测"⟩
theorem rule_673cae17021f_25 (e : Evidence) :
    review check_673cae17021f_25 e = .conflict ↔ conflictFacts check_673cae17021f_25 e :=
  conflict_iff check_673cae17021f_25 e
example : tests check_673cae17021f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二十一条（节选）　在租赁期间承租人不得擅自改变建筑物的消防设施。
擅自行为限制
-/
def check_355d2b53d59e_21 : Rule := ⟨.unilateral, "在租赁期间承租人", "擅自", "改变建筑物的消防设施"⟩
theorem rule_355d2b53d59e_21 (e : Evidence) :
    review check_355d2b53d59e_21 e = .conflict ↔ conflictFacts check_355d2b53d59e_21 e :=
  conflict_iff check_355d2b53d59e_21 e
example : tests check_355d2b53d59e_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十二条（节选）　禁止在湟水流域禁采区和禁采期从事河道采砂活动。
直接禁止行为
-/
def check_886bc59cec07_32 : Rule := ⟨.direct, "", "", "在湟水流域禁采区和禁采期从事河道采砂活动"⟩
theorem rule_886bc59cec07_32 (e : Evidence) :
    review check_886bc59cec07_32 e = .conflict ↔ conflictFacts check_886bc59cec07_32 e :=
  conflict_iff check_886bc59cec07_32 e
example : tests check_886bc59cec07_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十三条（节选）　禁止向湟水流域水体及岸坡、滩地倾倒或者堆放生活垃圾、建筑垃圾、工业固体废弃物以及其他污染物。
直接禁止行为
-/
def check_886bc59cec07_33 : Rule := ⟨.direct, "", "", "向湟水流域水体及岸坡、滩地倾倒或者堆放生活垃圾、建筑垃圾、工业固体废弃物以及其他污染物"⟩
theorem rule_886bc59cec07_33 (e : Evidence) :
    review check_886bc59cec07_33 e = .conflict ↔ conflictFacts check_886bc59cec07_33 e :=
  conflict_iff check_886bc59cec07_33 e
example : tests check_886bc59cec07_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十五条（节选）　禁止在湟水流域岸线管控范围内新建、扩建化工园区和化工项目。
直接禁止行为
-/
def check_886bc59cec07_35 : Rule := ⟨.direct, "", "", "在湟水流域岸线管控范围内新建、扩建化工园区和化工项目"⟩
theorem rule_886bc59cec07_35 (e : Evidence) :
    review check_886bc59cec07_35 e = .conflict ↔ conflictFacts check_886bc59cec07_35 e :=
  conflict_iff check_886bc59cec07_35 e
example : tests check_886bc59cec07_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十七条（节选）　畜禽养殖经营者不得向水体倾倒畜禽粪便、丢弃畜禽尸体及其他畜禽养殖废弃物。
直接禁止行为
-/
def check_886bc59cec07_47 : Rule := ⟨.direct, "畜禽养殖经营者", "", "向水体倾倒畜禽粪便、丢弃畜禽尸体及其他畜禽养殖废弃物"⟩
theorem rule_886bc59cec07_47 (e : Evidence) :
    review check_886bc59cec07_47 e = .conflict ↔ conflictFacts check_886bc59cec07_47 e :=
  conflict_iff check_886bc59cec07_47 e
example : tests check_886bc59cec07_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第四十九条（节选）　不得向水体倾倒船舶垃圾。
直接禁止行为
-/
def check_886bc59cec07_49 : Rule := ⟨.direct, "", "", "向水体倾倒船舶垃圾"⟩
theorem rule_886bc59cec07_49 (e : Evidence) :
    review check_886bc59cec07_49 e = .conflict ↔ conflictFacts check_886bc59cec07_49 e :=
  conflict_iff check_886bc59cec07_49 e
example : tests check_886bc59cec07_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第七十六条（节选）　专项维修资金专项用于物业共用部位、共用设施设备保修期满后的维修、更新和改造，不得挪作他用。
直接禁止行为
-/
def check_e5747f0801cf_76 : Rule := ⟨.direct, "专项维修资金专项用于物业共用部位、共用设施设备保修期满后的维修、更新和改造，", "", "挪作他用"⟩
theorem rule_e5747f0801cf_76 (e : Evidence) :
    review check_e5747f0801cf_76 e = .conflict ↔ conflictFacts check_e5747f0801cf_76 e :=
  conflict_iff check_e5747f0801cf_76 e
example : tests check_e5747f0801cf_76 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第十六条（节选）　未依法进行环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_d11045ed66cf_16 : Rule := ⟨.direct, "未依法进行环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_d11045ed66cf_16 (e : Evidence) :
    review check_d11045ed66cf_16 e = .conflict ↔ conflictFacts check_d11045ed66cf_16 e :=
  conflict_iff check_d11045ed66cf_16 e
example : tests check_d11045ed66cf_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第三十六条（节选）　禁止在禁采区和禁采期从事采砂活动。
直接禁止行为
-/
def check_d11045ed66cf_36 : Rule := ⟨.direct, "", "", "在禁采区和禁采期从事采砂活动"⟩
theorem rule_d11045ed66cf_36 (e : Evidence) :
    review check_d11045ed66cf_36 e = .conflict ↔ conflictFacts check_d11045ed66cf_36 e :=
  conflict_iff check_d11045ed66cf_36 e
example : tests check_d11045ed66cf_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第二十一条（节选）　不得为畜禽以及畜禽产品注水、注入其他物质的单位或者个人提供场所。
直接禁止行为
-/
def check_0c10d2f0eeb1_21 : Rule := ⟨.direct, "", "", "为畜禽以及畜禽产品注水、注入其他物质的单位或者个人提供场所"⟩
theorem rule_0c10d2f0eeb1_21 (e : Evidence) :
    review check_0c10d2f0eeb1_21 e = .conflict ↔ conflictFacts check_0c10d2f0eeb1_21 e :=
  conflict_iff check_0c10d2f0eeb1_21 e
example : tests check_0c10d2f0eeb1_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十条（节选）　禁止将探矿权、采矿权倒卖牟利。
直接禁止行为
-/
def check_06a1ef19c08b_40 : Rule := ⟨.direct, "", "", "将探矿权、采矿权倒卖牟利"⟩
theorem rule_06a1ef19c08b_40 (e : Evidence) :
    review check_06a1ef19c08b_40 e = .conflict ↔ conflictFacts check_06a1ef19c08b_40 e :=
  conflict_iff check_06a1ef19c08b_40 e
example : tests check_06a1ef19c08b_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十一条（节选）　社会科学普及经费和捐赠用于社会科学普及事业的款物，任何单位或者个人不得侵占、截留、挪用。
直接禁止行为
-/
def check_5d4de8d3b67a_31 : Rule := ⟨.direct, "社会科学普及经费和捐赠用于社会科学普及事业的款物，任何单位或者个人", "", "侵占、截留、挪用"⟩
theorem rule_5d4de8d3b67a_31 (e : Evidence) :
    review check_5d4de8d3b67a_31 e = .conflict ↔ conflictFacts check_5d4de8d3b67a_31 e :=
  conflict_iff check_5d4de8d3b67a_31 e
example : tests check_5d4de8d3b67a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二十三条（节选）　科协的资产、经费和各级人民政府对科协事业投入的不动产，任何单位和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_9bed4676d564_23 : Rule := ⟨.direct, "科协的资产、经费和各级人民政府对科协事业投入的不动产，任何单位和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_9bed4676d564_23 (e : Evidence) :
    review check_9bed4676d564_23 e = .conflict ↔ conflictFacts check_9bed4676d564_23 e :=
  conflict_iff check_9bed4676d564_23 e
example : tests check_9bed4676d564_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十八条（节选）　严禁任何机关和个人采取调换、私分、压价、内部选购等手段处理罚没物品。
直接禁止行为
-/
def check_0ae117306670_18 : Rule := ⟨.direct, "", "", "任何机关和个人采取调换、私分、压价、内部选购等手段处理罚没物品"⟩
theorem rule_0ae117306670_18 (e : Evidence) :
    review check_0ae117306670_18 e = .conflict ↔ conflictFacts check_0ae117306670_18 e :=
  conflict_iff check_0ae117306670_18 e
example : tests check_0ae117306670_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十条（节选）　赡养人不得违背老年人意愿将其与配偶分开赡养。
直接禁止行为
-/
def check_c62b7ada4f1a_10 : Rule := ⟨.direct, "赡养人", "", "违背老年人意愿将其与配偶分开赡养"⟩
theorem rule_c62b7ada4f1a_10 (e : Evidence) :
    review check_c62b7ada4f1a_10 e = .conflict ↔ conflictFacts check_c62b7ada4f1a_10 e :=
  conflict_iff check_c62b7ada4f1a_10 e
example : tests check_c62b7ada4f1a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十四条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚及婚后的生活。
直接禁止行为
-/
def check_c62b7ada4f1a_14 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人离婚、再婚及婚后的生活"⟩
theorem rule_c62b7ada4f1a_14 (e : Evidence) :
    review check_c62b7ada4f1a_14 e = .conflict ↔ conflictFacts check_c62b7ada4f1a_14 e :=
  conflict_iff check_c62b7ada4f1a_14 e
example : tests check_c62b7ada4f1a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第四十九条（节选）　禁止以歪曲、贬损等方式使用非物质文化遗产。
直接禁止行为
-/
def check_5c83bb455641_49 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式使用非物质文化遗产"⟩
theorem rule_5c83bb455641_49 (e : Evidence) :
    review check_5c83bb455641_49 e = .conflict ↔ conflictFacts check_5c83bb455641_49 e :=
  conflict_iff check_5c83bb455641_49 e
example : tests check_5c83bb455641_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第二十条（节选）　托幼机构、中小学门外道路两侧一百米范围内，不得划定为食品摊贩经营区域。
直接禁止行为
-/
def check_356f829d330f_20 : Rule := ⟨.direct, "托幼机构、中小学门外道路两侧一百米范围内，", "", "划定为食品摊贩经营区域"⟩
theorem rule_356f829d330f_20 (e : Evidence) :
    review check_356f829d330f_20 e = .conflict ↔ conflictFacts check_356f829d330f_20 e :=
  conflict_iff check_356f829d330f_20 e
example : tests check_356f829d330f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第二十四条（节选）　食品摊贩不得经营散装白酒、裱花蛋糕、生食水产品、凉菜以及其他不符合食品安全标准的食品。
直接禁止行为
-/
def check_356f829d330f_24 : Rule := ⟨.direct, "食品摊贩", "", "经营散装白酒、裱花蛋糕、生食水产品、凉菜以及其他不符合食品安全标准的食品"⟩
theorem rule_356f829d330f_24 (e : Evidence) :
    review check_356f829d330f_24 e = .conflict ↔ conflictFacts check_356f829d330f_24 e :=
  conflict_iff check_356f829d330f_24 e
example : tests check_356f829d330f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第五十二条（节选）　被撤销、吊销食品小作坊许可证、被撤销食品摊贩登记卡的，三年内不得再次申请食品小作坊许可、食品摊贩登记。
直接禁止行为
-/
def check_356f829d330f_52 : Rule := ⟨.direct, "被撤销、吊销食品小作坊许可证、被撤销食品摊贩登记卡的，三年内", "", "再次申请食品小作坊许可、食品摊贩登记"⟩
theorem rule_356f829d330f_52 (e : Evidence) :
    review check_356f829d330f_52 e = .conflict ↔ conflictFacts check_356f829d330f_52 e :=
  conflict_iff check_356f829d330f_52 e
example : tests check_356f829d330f_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
