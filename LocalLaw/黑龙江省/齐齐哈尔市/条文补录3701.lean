import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四十条（节选）　拟提请常务委员会会议审议表决的法规案，在法制委员会形成审议结果的报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_10332f7df3b4_40 : Rule := ⟨"拟提请常务委员会会议审议表决的法规案，在法制委员会形成审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_10332f7df3b4_40 (e : Evidence) :
    favorable (review check_10332f7df3b4_40 e) ↔ supported check_10332f7df3b4_40 e :=
  review_iff check_10332f7df3b4_40 e
example : tests check_10332f7df3b4_40 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十二条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当依法向城乡规划行政主管部门申请核发选址意见书。
事前履责分支核对
-/
def check_50564963874a_32 : Rule := ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前", .before, "", .duty, "依法向城乡规划行政主管部门申请核发选址意见书"⟩
theorem rule_50564963874a_32 (e : Evidence) :
    favorable (review check_50564963874a_32 e) ↔ supported check_50564963874a_32 e :=
  review_iff check_50564963874a_32 e
example : tests check_50564963874a_32 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第十三条（节选）　市政、通信、电力、交通等公共设施建设影响城市绿化的，施工前，建设单位应当会同城市绿化行政主管部门采取保护绿地和树木的措施。
事前履责分支核对
-/
def check_cfa8b89b2fd6_13 : Rule := ⟨"市政、通信、电力、交通等公共设施建设影响城市绿化的，施工前", .before, "建设单位", .duty, "会同城市绿化行政主管部门采取保护绿地和树木的措施"⟩
theorem rule_cfa8b89b2fd6_13 (e : Evidence) :
    favorable (review check_cfa8b89b2fd6_13 e) ↔ supported check_cfa8b89b2fd6_13 e :=
  review_iff check_cfa8b89b2fd6_13 e
example : tests check_cfa8b89b2fd6_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十条（节选）　开发利用水资源，用于农田灌溉、工业生产和城市生活供水的，应当采用先进的节约用水技术、工艺和设备加强对水的重复利用和循环利用，提高水的利用率。
条件履责分支核对
-/
def check_a63113e4cea6_10 : Rule := ⟨"开发利用水资源，用于农田灌溉、工业生产和城市生活供水的", .caseFact, "", .duty, "采用先进的节约用水技术、工艺和设备加强对水的重复利用和循环利用，提高水的利用率"⟩
theorem rule_a63113e4cea6_10 (e : Evidence) :
    favorable (review check_a63113e4cea6_10 e) ↔ supported check_a63113e4cea6_10 e :=
  review_iff check_a63113e4cea6_10 e
example : tests check_a63113e4cea6_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第二十九条（节选）　新建、改建、扩建工程项目，需要使用或者增加城市公共供水或者自建设施供水的，必须有节约用水措施，配套建设节水设施，安装符合国家和省节约用水标准的装置。
条件履责分支核对
-/
def check_a63113e4cea6_29 : Rule := ⟨"新建、改建、扩建工程项目，需要使用或者增加城市公共供水或者自建设施供水的", .caseFact, "", .duty, "有节约用水措施，配套建设节水设施，安装符合国家和省节约用水标准的装置"⟩
theorem rule_a63113e4cea6_29 (e : Evidence) :
    favorable (review check_a63113e4cea6_29 e) ↔ supported check_a63113e4cea6_29 e :=
  review_iff check_a63113e4cea6_29 e
example : tests check_a63113e4cea6_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
