import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第十三条（节选）　养犬人为个人的，应当具备完全民事行为能力，在本市有固定住（居）所。
条件履责分支核对
-/
def check_c99f1a381330_13 : Rule := ⟨"养犬人为个人的", .caseFact, "", .duty, "具备完全民事行为能力，在本市有固定住（居）所"⟩
theorem rule_c99f1a381330_13 (e : Evidence) :
    favorable (review check_c99f1a381330_13 e) ↔ supported check_c99f1a381330_13 e :=
  review_iff check_c99f1a381330_13 e
example : tests check_c99f1a381330_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十五条（节选）　城市更新、村庄拆迁前，有关居民委员会、村民委员会应当调查统计犬只饲养情况，劝导养犬人依法合理处置放弃饲养的犬只。
事前履责分支核对
-/
def check_c99f1a381330_25 : Rule := ⟨"城市更新、村庄拆迁前", .before, "有关居民委员会、村民委员会", .duty, "调查统计犬只饲养情况，劝导养犬人依法合理处置放弃饲养的犬只"⟩
theorem rule_c99f1a381330_25 (e : Evidence) :
    favorable (review check_c99f1a381330_25 e) ↔ supported check_c99f1a381330_25 e :=
  review_iff check_c99f1a381330_25 e
example : tests check_c99f1a381330_25 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十一条（节选）　市人民代表大会举行会议前，常务委员会认为必要的，可以将准备提请会议审议的地方性法规案公布，征求意见，并将意见整理印发会议。
条件授权分支核对
-/
def check_deea71102baa_21 : Rule := ⟨"市人民代表大会举行会议前，常务委员会认为必要的", .caseFact, "", .permission, "将准备提请会议审议的地方性法规案公布，征求意见，并将意见整理印发会议"⟩
theorem rule_deea71102baa_21 (e : Evidence) :
    favorable (review check_deea71102baa_21 e) ↔ supported check_deea71102baa_21 e :=
  review_iff check_deea71102baa_21 e
example : tests check_deea71102baa_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二十条（节选）　规划行政主管部门在审批建设项目规划方案时，应当按照本条例第十九条规定的绿地面积标准，确保城市绿地面积。
当时履责分支核对
-/
def check_b2c5ca888163_20 : Rule := ⟨"规划行政主管部门在审批建设项目规划方案时", .atEvent, "", .duty, "按照本条例第十九条规定的绿地面积标准，确保城市绿地面积"⟩
theorem rule_b2c5ca888163_20 (e : Evidence) :
    favorable (review check_b2c5ca888163_20 e) ↔ supported check_b2c5ca888163_20 e :=
  review_iff check_b2c5ca888163_20 e
example : tests check_b2c5ca888163_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十三条（节选）　因违反法律法规规定造成大汶口文化遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依照有关诉讼法的规定提起公益诉讼。
条件授权分支核对
-/
def check_99aad82d84eb_23 : Rule := ⟨"因违反法律法规规定造成大汶口文化遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "依照有关诉讼法的规定提起公益诉讼"⟩
theorem rule_99aad82d84eb_23 (e : Evidence) :
    favorable (review check_99aad82d84eb_23 e) ↔ supported check_99aad82d84eb_23 e :=
  review_iff check_99aad82d84eb_23 e
example : tests check_99aad82d84eb_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四十二条（节选）　老年人的子女以及其他依法负有赡养、扶养义务的人，拒绝履行赡养、扶养义务的，居民委员会、村民委员会或者赡养人、扶养人所在单位应当给予批评教育，并督促其履行。
条件履责分支核对
-/
def check_640fdb30557a_42 : Rule := ⟨"老年人的子女以及其他依法负有赡养、扶养义务的人，拒绝履行赡养、扶养义务的", .caseFact, "居民委员会、村民委员会或者赡养人、扶养人所在单位", .duty, "给予批评教育，并督促其履行"⟩
theorem rule_640fdb30557a_42 (e : Evidence) :
    favorable (review check_640fdb30557a_42 e) ↔ supported check_640fdb30557a_42 e :=
  review_iff check_640fdb30557a_42 e
example : tests check_640fdb30557a_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第三十三条（节选）　本市志愿者、志愿服务组织到市外、境外开展志愿服务活动，或者开展涉外合作的，应当遵守国家有关法律法规和政策规定，在本市内的有关事宜，适用本条例。
条件履责分支核对
-/
def check_bac16612ad55_33 : Rule := ⟨"本市志愿者、志愿服务组织到市外、境外开展志愿服务活动，或者开展涉外合作的", .caseFact, "", .duty, "遵守国家有关法律法规和政策规定，在本市内的有关事宜，适用本条例"⟩
theorem rule_bac16612ad55_33 (e : Evidence) :
    favorable (review check_bac16612ad55_33 e) ↔ supported check_bac16612ad55_33 e :=
  review_iff check_bac16612ad55_33 e
example : tests check_bac16612ad55_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十条（节选）　确需变更的，应当按照本条例的规定修改、公布。
条件履责分支核对
-/
def check_95b86cd61084_10 : Rule := ⟨"确需变更的", .caseFact, "", .duty, "按照本条例的规定修改、公布"⟩
theorem rule_95b86cd61084_10 (e : Evidence) :
    favorable (review check_95b86cd61084_10 e) ↔ supported check_95b86cd61084_10 e :=
  review_iff check_95b86cd61084_10 e
example : tests check_95b86cd61084_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十四条（节选）　自然资源和规划、住房和城乡建设、城市管理、水利、水文等行业主管部门在接到暴雨预警信号后，应当会同气象主管机构等有关部门，密切研判因暴雨引发的灾害风险，并依照职责适时发布地质、山洪、洪水、城市内涝等灾害预警。
事后履责分支核对
-/
def check_64e73dee8304_14 : Rule := ⟨"自然资源和规划、住房和城乡建设、城市管理、水利、水文等行业主管部门在接到暴雨预警信号后", .after, "", .duty, "会同气象主管机构等有关部门，密切研判因暴雨引发的灾害风险，并依照职责适时发布地质、山洪、洪水、城市内涝等灾害预警"⟩
theorem rule_64e73dee8304_14 (e : Evidence) :
    favorable (review check_64e73dee8304_14 e) ↔ supported check_64e73dee8304_14 e :=
  review_iff check_64e73dee8304_14 e
example : tests check_64e73dee8304_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十九条（节选）　没有条件治理修复或者治理修复不符合要求的，应当缴纳土地治理修复费用，专项用于治理修复。
条件履责分支核对
-/
def check_cc68abffa4dd_19 : Rule := ⟨"没有条件治理修复或者治理修复不符合要求的", .caseFact, "", .duty, "缴纳土地治理修复费用，专项用于治理修复"⟩
theorem rule_cc68abffa4dd_19 (e : Evidence) :
    favorable (review check_cc68abffa4dd_19 e) ↔ supported check_cc68abffa4dd_19 e :=
  review_iff check_cc68abffa4dd_19 e
example : tests check_cc68abffa4dd_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十五条（节选）　违反法律、法规规定，造成汶阳田面积减少、质量下降、功能退化或者生态环境损害的，应当依法治理修复、赔偿损失。
条件履责分支核对
-/
def check_cc68abffa4dd_25 : Rule := ⟨"违反法律、法规规定，造成汶阳田面积减少、质量下降、功能退化或者生态环境损害的", .caseFact, "", .duty, "依法治理修复、赔偿损失"⟩
theorem rule_cc68abffa4dd_25 (e : Evidence) :
    favorable (review check_cc68abffa4dd_25 e) ↔ supported check_cc68abffa4dd_25 e :=
  review_iff check_cc68abffa4dd_25 e
example : tests check_cc68abffa4dd_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第三十九条（节选）　生活垃圾收集、运输、处理单位发现交付收集、运输、处理的生活垃圾不符合分类标准的，应当告知投放人、责任人或者收集、运输者，要求其按规定分拣后分类交付；
条件履责分支核对
-/
def check_0b36fc171dda_39 : Rule := ⟨"生活垃圾收集、运输、处理单位发现交付收集、运输、处理的生活垃圾不符合分类标准的", .caseFact, "", .duty, "告知投放人、责任人或者收集、运输者，要求其按规定分拣后分类交付"⟩
theorem rule_0b36fc171dda_39 (e : Evidence) :
    favorable (review check_0b36fc171dda_39 e) ↔ supported check_0b36fc171dda_39 e :=
  review_iff check_0b36fc171dda_39 e
example : tests check_0b36fc171dda_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
