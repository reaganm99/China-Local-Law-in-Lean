import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第十五条（节选）　城市中现有的中小学校、幼儿园生均占地面积未达到本条例规定标准的，市、县级人民政府应当按照中小学校、幼儿园布局专项规划，在城镇建设改造时优先解决。
条件履责分支核对
-/
def check_8fee1b776d0f_15 : Rule := ⟨"城市中现有的中小学校、幼儿园生均占地面积未达到本条例规定标准的", .caseFact, "市、县级人民政府", .duty, "按照中小学校、幼儿园布局专项规划，在城镇建设改造时优先解决"⟩
theorem rule_8fee1b776d0f_15 (e : Evidence) :
    favorable (review check_8fee1b776d0f_15 e) ↔ supported check_8fee1b776d0f_15 e :=
  review_iff check_8fee1b776d0f_15 e
example : tests check_8fee1b776d0f_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十条（节选）　新建、改建、扩建居民住宅项目，在项目用地内自行配套建设幼儿园的，城乡规划主管部门在出具规划条件时，应当对配套建设幼儿园的占地面积、建设规模等做出具体规定，作为国有土地使用权出让合同的组成部分。
当时履责分支核对
-/
def check_8fee1b776d0f_30 : Rule := ⟨"新建、改建、扩建居民住宅项目，在项目用地内自行配套建设幼儿园的，城乡规划主管部门在出具规划条件时", .atEvent, "", .duty, "对配套建设幼儿园的占地面积、建设规模等做出具体规定，作为国有土地使用权出让合同的组成部分"⟩
theorem rule_8fee1b776d0f_30 (e : Evidence) :
    favorable (review check_8fee1b776d0f_30 e) ↔ supported check_8fee1b776d0f_30 e :=
  review_iff check_8fee1b776d0f_30 e
example : tests check_8fee1b776d0f_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十八条（节选）　新建、改建、扩建居民住宅项目，因规划布局限制等不能配套建设中小学校、幼儿园或者达不到配套建设相应标准的，开发建设单位应当按照市、县级人民政府规定的标准分别缴纳相应配套建设资金。
条件履责分支核对
-/
def check_8fee1b776d0f_38 : Rule := ⟨"新建、改建、扩建居民住宅项目，因规划布局限制等不能配套建设中小学校、幼儿园或者达不到配套建设相应标准的", .caseFact, "开发建设单位", .duty, "按照市、县级人民政府规定的标准分别缴纳相应配套建设资金"⟩
theorem rule_8fee1b776d0f_38 (e : Evidence) :
    favorable (review check_8fee1b776d0f_38 e) ↔ supported check_8fee1b776d0f_38 e :=
  review_iff check_8fee1b776d0f_38 e
example : tests check_8fee1b776d0f_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十五条（节选）　纳入保护名录的保护对象严重损毁、灭失，或者保护对象的层级和类型发生变化，需要对保护名录进行调整的，应当由相关部门提出方案，按照相关规定报原批准机关批准后予以调整并公布。
条件履责分支核对
-/
def check_58cdca8ade8f_15 : Rule := ⟨"纳入保护名录的保护对象严重损毁、灭失，或者保护对象的层级和类型发生变化，需要对保护名录进行调整的", .caseFact, "", .duty, "由相关部门提出方案，按照相关规定报原批准机关批准后予以调整并公布"⟩
theorem rule_58cdca8ade8f_15 (e : Evidence) :
    favorable (review check_58cdca8ade8f_15 e) ↔ supported check_58cdca8ade8f_15 e :=
  review_iff check_58cdca8ade8f_15 e
example : tests check_58cdca8ade8f_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十条（节选）　因道路改建或者其他原因确需拆除、迁移公共汽车客运服务设施的，相关单位应当征求交通运输主管部门的意见，并与产权单位签订补建或者补偿协议。
条件履责分支核对
-/
def check_5d78b5f33c4b_20 : Rule := ⟨"因道路改建或者其他原因确需拆除、迁移公共汽车客运服务设施的", .caseFact, "相关单位", .duty, "征求交通运输主管部门的意见，并与产权单位签订补建或者补偿协议"⟩
theorem rule_5d78b5f33c4b_20 (e : Evidence) :
    favorable (review check_5d78b5f33c4b_20 e) ↔ supported check_5d78b5f33c4b_20 e :=
  review_iff check_5d78b5f33c4b_20 e
example : tests check_5d78b5f33c4b_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十二条（节选）　建设工程项目附属的绿地面积（附属绿地）因特定条件限制达不到本条例规定标准的，建设单位或者产权单位应当按原审批程序及就近等值原则（含土地价值）报批后在指定区域内异地补建。
条件履责分支核对
-/
def check_c0c1300d0bb2_22 : Rule := ⟨"建设工程项目附属的绿地面积（附属绿地）因特定条件限制达不到本条例规定标准的", .caseFact, "建设单位或者产权单位", .duty, "按原审批程序及就近等值原则（含土地价值）报批后在指定区域内异地补建"⟩
theorem rule_c0c1300d0bb2_22 (e : Evidence) :
    favorable (review check_c0c1300d0bb2_22 e) ↔ supported check_c0c1300d0bb2_22 e :=
  review_iff check_c0c1300d0bb2_22 e
example : tests check_c0c1300d0bb2_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十一条（节选）　实施老旧厂区更新改造的，应当注重工业遗产保护和活化利用，明确保留保护建筑，依法依规开展修缮、维护；
条件履责分支核对
-/
def check_37a0abc9ece6_21 : Rule := ⟨"实施老旧厂区更新改造的", .caseFact, "", .duty, "注重工业遗产保护和活化利用，明确保留保护建筑，依法依规开展修缮、维护"⟩
theorem rule_37a0abc9ece6_21 (e : Evidence) :
    favorable (review check_37a0abc9ece6_21 e) ↔ supported check_37a0abc9ece6_21 e :=
  review_iff check_37a0abc9ece6_21 e
example : tests check_37a0abc9ece6_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十二条（节选）　实施老旧街区更新改造的，应当完善老旧楼宇等建筑安全和使用功能、消除安全隐患、提升空间品质、优化业态结构，建设精品街道、城市客厅等活力街区，打造一刻钟便民生活圈。
条件履责分支核对
-/
def check_37a0abc9ece6_22 : Rule := ⟨"实施老旧街区更新改造的", .caseFact, "", .duty, "完善老旧楼宇等建筑安全和使用功能、消除安全隐患、提升空间品质、优化业态结构，建设精品街道、城市客厅等活力街区，打造一刻钟便民生活圈"⟩
theorem rule_37a0abc9ece6_22 (e : Evidence) :
    favorable (review check_37a0abc9ece6_22 e) ↔ supported check_37a0abc9ece6_22 e :=
  review_iff check_37a0abc9ece6_22 e
example : tests check_37a0abc9ece6_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十五条（节选）　实施公共空间更新改造的，应当统筹绿色空间、滨水空间、慢行系统等，改善环境品质与风貌特色。
条件履责分支核对
-/
def check_37a0abc9ece6_25 : Rule := ⟨"实施公共空间更新改造的", .caseFact, "", .duty, "统筹绿色空间、滨水空间、慢行系统等，改善环境品质与风貌特色"⟩
theorem rule_37a0abc9ece6_25 (e : Evidence) :
    favorable (review check_37a0abc9ece6_25 e) ↔ supported check_37a0abc9ece6_25 e :=
  review_iff check_37a0abc9ece6_25 e
example : tests check_37a0abc9ece6_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十六条（节选）　建设项目在投入生产或者使用前，建设单位应当按照国家规定，对配套建设的污染防治设施进行验收。
事前履责分支核对
-/
def check_a1c784951de7_16 : Rule := ⟨"建设项目在投入生产或者使用前", .before, "建设单位", .duty, "按照国家规定，对配套建设的污染防治设施进行验收"⟩
theorem rule_a1c784951de7_16 (e : Evidence) :
    favorable (review check_a1c784951de7_16 e) ↔ supported check_a1c784951de7_16 e :=
  review_iff check_a1c784951de7_16 e
example : tests check_a1c784951de7_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第十七条（节选）　在清西陵陵区拍摄电影、电视剧、经营性录像或者摄影的，应当签订安全管理责任书，并按规定缴纳相关费用，在文物管理人员的监督下进行。
条件履责分支核对
-/
def check_4166e0b9b397_17 : Rule := ⟨"在清西陵陵区拍摄电影、电视剧、经营性录像或者摄影的", .caseFact, "", .duty, "签订安全管理责任书，并按规定缴纳相关费用，在文物管理人员的监督下进行"⟩
theorem rule_4166e0b9b397_17 (e : Evidence) :
    favorable (review check_4166e0b9b397_17 e) ↔ supported check_4166e0b9b397_17 e :=
  review_iff check_4166e0b9b397_17 e
example : tests check_4166e0b9b397_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十条（节选）　企业人员在职业教育产教融合中取得的教育教学成果，符合规定条件的，可以认定为技术或者科研成果。
条件授权分支核对
-/
def check_47a37fefe171_20 : Rule := ⟨"企业人员在职业教育产教融合中取得的教育教学成果，符合规定条件的", .caseFact, "", .permission, "认定为技术或者科研成果"⟩
theorem rule_47a37fefe171_20 (e : Evidence) :
    favorable (review check_47a37fefe171_20 e) ↔ supported check_47a37fefe171_20 e :=
  review_iff check_47a37fefe171_20 e
example : tests check_47a37fefe171_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
