import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第七条（节选）　鼓励企业事业单位和其他有关组织依法建立专利制度，做好专利申请、实施和保护工作。
政策表述与事项
-/
def check_d78400280e99_7 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他有关组织依法建立专利制度，做好专利申请、实施和保护工作"⟩
theorem rule_d78400280e99_7 (e : Evidence) (cs : List Claim) :
    review check_d78400280e99_7 e cs = .matchesText ↔ applies check_d78400280e99_7 e cs :=
  matches_iff check_d78400280e99_7 e cs
example : tests check_d78400280e99_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十六条（节选）　支持长春国家农业高新技术产业示范区建设，促进农业与科技深度融合发展。
政策表述与事项
-/
def check_d99aee4c0f45_16 : Rule := ⟨"", [.support], .none, "长春国家农业高新技术产业示范区建设，促进农业与科技深度融合发展"⟩
theorem rule_d99aee4c0f45_16 (e : Evidence) (cs : List Claim) :
    review check_d99aee4c0f45_16 e cs = .matchesText ↔ applies check_d99aee4c0f45_16 e cs :=
  matches_iff check_d99aee4c0f45_16 e cs
example : tests check_d99aee4c0f45_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十五条（节选）　鼓励和支持金融机构为乡村振兴提供金融产品和服务，完善政府性融资担保机制。
政策表述与事项
-/
def check_d99aee4c0f45_55 : Rule := ⟨"", [.encourage, .support], .none, "金融机构为乡村振兴提供金融产品和服务，完善政府性融资担保机制"⟩
theorem rule_d99aee4c0f45_55 (e : Evidence) (cs : List Claim) :
    review check_d99aee4c0f45_55 e cs = .matchesText ↔ applies check_d99aee4c0f45_55 e cs :=
  matches_iff check_d99aee4c0f45_55 e cs
example : tests check_d99aee4c0f45_55 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第九条（节选）　鼓励长春国家自主创新示范区、吉林长春国家农业高新技术产业示范区和各开发区开展人才发展工作改革先行先试，创造可复制推广的经验。
政策表述与事项
-/
def check_fd0676113048_9 : Rule := ⟨"", [.encourage], .none, "长春国家自主创新示范区、吉林长春国家农业高新技术产业示范区和各开发区开展人才发展工作改革先行先试，创造可复制推广的经验"⟩
theorem rule_fd0676113048_9 (e : Evidence) (cs : List Claim) :
    review check_fd0676113048_9 e cs = .matchesText ↔ applies check_fd0676113048_9 e cs :=
  matches_iff check_fd0676113048_9 e cs
example : tests check_fd0676113048_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第二十二条（节选）　鼓励、支持高等学校围绕本市发展战略，推动新工科、新医科、新农科、新文科建设，加快培养高水平创新型人才、复合型人才和应用型人才。
政策表述与事项
-/
def check_fd0676113048_22 : Rule := ⟨"", [.encourage, .support], .none, "高等学校围绕本市发展战略，推动新工科、新医科、新农科、新文科建设，加快培养高水平创新型人才、复合型人才和应用型人才"⟩
theorem rule_fd0676113048_22 (e : Evidence) (cs : List Claim) :
    review check_fd0676113048_22 e cs = .matchesText ↔ applies check_fd0676113048_22 e cs :=
  matches_iff check_fd0676113048_22 e cs
example : tests check_fd0676113048_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十四条（节选）　鼓励金融机构开发金融产品，为人才创新创业提供知识产权质押、股权质押等金融服务。
政策表述与事项
-/
def check_fd0676113048_34 : Rule := ⟨"", [.encourage], .none, "金融机构开发金融产品，为人才创新创业提供知识产权质押、股权质押等金融服务"⟩
theorem rule_fd0676113048_34 (e : Evidence) (cs : List Claim) :
    review check_fd0676113048_34 e cs = .matchesText ↔ applies check_fd0676113048_34 e cs :=
  matches_iff check_fd0676113048_34 e cs
example : tests check_fd0676113048_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十九条（节选）　鼓励企业设立首席研究员、首席科学家、首席工程师、首席技师等岗位，并根据其实际贡献给予相应待遇。
政策表述与事项
-/
def check_fd0676113048_39 : Rule := ⟨"", [.encourage], .none, "企业设立首席研究员、首席科学家、首席工程师、首席技师等岗位，并根据其实际贡献给予相应待遇"⟩
theorem rule_fd0676113048_39 (e : Evidence) (cs : List Claim) :
    review check_fd0676113048_39 e cs = .matchesText ↔ applies check_fd0676113048_39 e cs :=
  matches_iff check_fd0676113048_39 e cs
example : tests check_fd0676113048_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第六条（节选）　鼓励在创新示范区和开发区等区域内开展先行先试，创造可复制可推广的优化营商环境做法。
政策表述与事项
-/
def check_45549668c7df_6 : Rule := ⟨"", [.encourage], .none, "在创新示范区和开发区等区域内开展先行先试，创造可复制可推广的优化营商环境做法"⟩
theorem rule_45549668c7df_6 (e : Evidence) (cs : List Claim) :
    review check_45549668c7df_6 e cs = .matchesText ↔ applies check_45549668c7df_6 e cs :=
  matches_iff check_45549668c7df_6 e cs
example : tests check_45549668c7df_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十五条（节选）　支持经营主体建设产业互联网平台，为产业数字化应用提供数据、数字化产品、数字化服务等要素支撑，运用数字化手段，实现产业链上下游协同合作。
政策表述与事项
-/
def check_45549668c7df_45 : Rule := ⟨"", [.support], .none, "经营主体建设产业互联网平台，为产业数字化应用提供数据、数字化产品、数字化服务等要素支撑，运用数字化手段，实现产业链上下游协同合作"⟩
theorem rule_45549668c7df_45 (e : Evidence) (cs : List Claim) :
    review check_45549668c7df_45 e cs = .matchesText ↔ applies check_45549668c7df_45 e cs :=
  matches_iff check_45549668c7df_45 e cs
example : tests check_45549668c7df_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十四条（节选）　支持融资担保机构入驻融资信用服务平台，优化融资对接，合理简化融资担保相关手续，提高融资服务效率，降低融资成本。
政策表述与事项
-/
def check_4fb0b796d6ac_14 : Rule := ⟨"", [.support], .none, "融资担保机构入驻融资信用服务平台，优化融资对接，合理简化融资担保相关手续，提高融资服务效率，降低融资成本"⟩
theorem rule_4fb0b796d6ac_14 (e : Evidence) (cs : List Claim) :
    review check_4fb0b796d6ac_14 e cs = .matchesText ↔ applies check_4fb0b796d6ac_14 e cs :=
  matches_iff check_4fb0b796d6ac_14 e cs
example : tests check_4fb0b796d6ac_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十六条（节选）　鼓励中小企业建设绿色工厂，实施绿色供应链管理，开发绿色设计产品。
政策表述与事项
-/
def check_4fb0b796d6ac_16 : Rule := ⟨"", [.encourage], .none, "中小企业建设绿色工厂，实施绿色供应链管理，开发绿色设计产品"⟩
theorem rule_4fb0b796d6ac_16 (e : Evidence) (cs : List Claim) :
    review check_4fb0b796d6ac_16 e cs = .matchesText ↔ applies check_4fb0b796d6ac_16 e cs :=
  matches_iff check_4fb0b796d6ac_16 e cs
example : tests check_4fb0b796d6ac_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第十七条（节选）　支持中小企业创造就业岗位，对积极吸纳就业的中小企业按照规定给予扶持。
政策表述与事项
-/
def check_4fb0b796d6ac_17 : Rule := ⟨"", [.support], .none, "中小企业创造就业岗位，对积极吸纳就业的中小企业按照规定给予扶持"⟩
theorem rule_4fb0b796d6ac_17 (e : Evidence) (cs : List Claim) :
    review check_4fb0b796d6ac_17 e cs = .matchesText ↔ applies check_4fb0b796d6ac_17 e cs :=
  matches_iff check_4fb0b796d6ac_17 e cs
example : tests check_4fb0b796d6ac_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十四条（节选）　支持数字化转型服务机构、互联网平台企业、工业互联网平台企业等主体，开发具备细分行业特性的数字化转型产品服务，并针对中小企业个性化转型需求提供诊断服务和解决方案。
政策表述与事项
-/
def check_4fb0b796d6ac_24 : Rule := ⟨"", [.support], .none, "数字化转型服务机构、互联网平台企业、工业互联网平台企业等主体，开发具备细分行业特性的数字化转型产品服务，并针对中小企业个性化转型需求提供诊断服务和解决方案"⟩
theorem rule_4fb0b796d6ac_24 (e : Evidence) (cs : List Claim) :
    review check_4fb0b796d6ac_24 e cs = .matchesText ↔ applies check_4fb0b796d6ac_24 e cs :=
  matches_iff check_4fb0b796d6ac_24 e cs
example : tests check_4fb0b796d6ac_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第二十七条（节选）　鼓励大型企业通过协作配套、协同创新、共建载体、资源共享等形式，带动和促进中小企业发展。
政策表述与事项
-/
def check_4fb0b796d6ac_27 : Rule := ⟨"", [.encourage], .none, "大型企业通过协作配套、协同创新、共建载体、资源共享等形式，带动和促进中小企业发展"⟩
theorem rule_4fb0b796d6ac_27 (e : Evidence) (cs : List Claim) :
    review check_4fb0b796d6ac_27 e cs = .matchesText ↔ applies check_4fb0b796d6ac_27 e cs :=
  matches_iff check_4fb0b796d6ac_27 e cs
example : tests check_4fb0b796d6ac_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第三十七条（节选）　支持有关机构、高等学校开展针对中小企业经营管理以及生产技术等方面的人员培训，提高企业营销、管理和技术水平。
政策表述与事项
-/
def check_4fb0b796d6ac_37 : Rule := ⟨"", [.support], .none, "有关机构、高等学校开展针对中小企业经营管理以及生产技术等方面的人员培训，提高企业营销、管理和技术水平"⟩
theorem rule_4fb0b796d6ac_37 (e : Evidence) (cs : List Claim) :
    review check_4fb0b796d6ac_37 e cs = .matchesText ↔ applies check_4fb0b796d6ac_37 e cs :=
  matches_iff check_4fb0b796d6ac_37 e cs
example : tests check_4fb0b796d6ac_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十五条（节选）　倡导养犬人对饲养的犬只实施绝育措施。
政策表述与事项
-/
def check_f608e370159b_25 : Rule := ⟨"", [.advocate], .none, "养犬人对饲养的犬只实施绝育措施"⟩
theorem rule_f608e370159b_25 (e : Evidence) (cs : List Claim) :
    review check_f608e370159b_25 e cs = .matchesText ↔ applies check_f608e370159b_25 e cs :=
  matches_iff check_f608e370159b_25 e cs
example : tests check_f608e370159b_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十四条（节选）　鼓励医疗机构、养老机构、物业服务企业、家政服务企业以及其他社会组织和个人，提供居家社区养老服务。
政策表述与事项
-/
def check_1f7058b70cb9_24 : Rule := ⟨"", [.encourage], .none, "医疗机构、养老机构、物业服务企业、家政服务企业以及其他社会组织和个人，提供居家社区养老服务"⟩
theorem rule_1f7058b70cb9_24 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_24 e cs = .matchesText ↔ applies check_1f7058b70cb9_24 e cs :=
  matches_iff check_1f7058b70cb9_24 e cs
example : tests check_1f7058b70cb9_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十五条（节选）　鼓励物业服务企业按照有关规定，将小区闲置或者低效使用的房屋和设施改造用于居家社区养老服务，对小区设施进行适老化改造。
政策表述与事项
-/
def check_1f7058b70cb9_25 : Rule := ⟨"", [.encourage], .none, "物业服务企业按照有关规定，将小区闲置或者低效使用的房屋和设施改造用于居家社区养老服务，对小区设施进行适老化改造"⟩
theorem rule_1f7058b70cb9_25 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_25 e cs = .matchesText ↔ applies check_1f7058b70cb9_25 e cs :=
  matches_iff check_1f7058b70cb9_25 e cs
example : tests check_1f7058b70cb9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三十五条（节选）　鼓励和支持乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导。
政策表述与事项
-/
def check_1f7058b70cb9_35 : Rule := ⟨"", [.encourage, .support], .none, "乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导"⟩
theorem rule_1f7058b70cb9_35 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_35 e cs = .matchesText ↔ applies check_1f7058b70cb9_35 e cs :=
  matches_iff check_1f7058b70cb9_35 e cs
example : tests check_1f7058b70cb9_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四十九条（节选）　支持养老机构配备康复设备或者设置康复区，提供康复服务。
政策表述与事项
-/
def check_1f7058b70cb9_49 : Rule := ⟨"", [.support], .none, "养老机构配备康复设备或者设置康复区，提供康复服务"⟩
theorem rule_1f7058b70cb9_49 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_49 e cs = .matchesText ↔ applies check_1f7058b70cb9_49 e cs :=
  matches_iff check_1f7058b70cb9_49 e cs
example : tests check_1f7058b70cb9_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十一条（节选）　支持医疗机构与养老服务机构建立协作机制，健全医疗服务与养老服务转介机制，建立康复病床、预约就诊、急诊就诊、医疗巡诊等医疗服务绿色通道，为老年人接受医疗服务提供便利。
政策表述与事项
-/
def check_1f7058b70cb9_51 : Rule := ⟨"", [.support], .none, "医疗机构与养老服务机构建立协作机制，健全医疗服务与养老服务转介机制，建立康复病床、预约就诊、急诊就诊、医疗巡诊等医疗服务绿色通道，为老年人接受医疗服务提供便利"⟩
theorem rule_1f7058b70cb9_51 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_51 e cs = .matchesText ↔ applies check_1f7058b70cb9_51 e cs :=
  matches_iff check_1f7058b70cb9_51 e cs
example : tests check_1f7058b70cb9_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第五十七条（节选）　鼓励养老服务与文化、旅游、家政、餐饮、体育、教育、健康、金融、物业、保险等行业融合发展，依托气候、森林、温泉等资源，开展旅游康养、森林康养、温泉康养、运动康养等特色康养服务。
政策表述与事项
-/
def check_1f7058b70cb9_57 : Rule := ⟨"", [.encourage], .none, "养老服务与文化、旅游、家政、餐饮、体育、教育、健康、金融、物业、保险等行业融合发展，依托气候、森林、温泉等资源，开展旅游康养、森林康养、温泉康养、运动康养等特色康养服务"⟩
theorem rule_1f7058b70cb9_57 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_57 e cs = .matchesText ↔ applies check_1f7058b70cb9_57 e cs :=
  matches_iff check_1f7058b70cb9_57 e cs
example : tests check_1f7058b70cb9_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第六十一条（节选）　鼓励和支持高等学校、中等职业学校和职业培训机构，设置健康养老、老年医学、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗机构设立教学实践基地，培养养老服务专业人才。
政策表述与事项
-/
def check_1f7058b70cb9_61 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、中等职业学校和职业培训机构，设置健康养老、老年医学、康复、护理等养老服务相关专业或者培训项目，在养老服务机构、医疗机构设立教学实践基地，培养养老服务专业人才"⟩
theorem rule_1f7058b70cb9_61 (e : Evidence) (cs : List Claim) :
    review check_1f7058b70cb9_61 e cs = .matchesText ↔ applies check_1f7058b70cb9_61 e cs :=
  matches_iff check_1f7058b70cb9_61 e cs
example : tests check_1f7058b70cb9_61 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十一条（节选）　鼓励开展农村环境治理科学技术研究，推广、应用先进技术，提高农村环境治理水平。
政策表述与事项
-/
def check_b66879de6dcf_11 : Rule := ⟨"", [.encourage], .none, "开展农村环境治理科学技术研究，推广、应用先进技术，提高农村环境治理水平"⟩
theorem rule_b66879de6dcf_11 (e : Evidence) (cs : List Claim) :
    review check_b66879de6dcf_11 e cs = .matchesText ↔ applies check_b66879de6dcf_11 e cs :=
  matches_iff check_b66879de6dcf_11 e cs
example : tests check_b66879de6dcf_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第五条（节选）　鼓励动物诊疗机构建立行业协会，推进行业诚信体系建设，加强行业自律，提高服务水平。
政策表述与事项
-/
def check_05eda03d566b_5 : Rule := ⟨"", [.encourage], .none, "动物诊疗机构建立行业协会，推进行业诚信体系建设，加强行业自律，提高服务水平"⟩
theorem rule_05eda03d566b_5 (e : Evidence) (cs : List Claim) :
    review check_05eda03d566b_5 e cs = .matchesText ↔ applies check_05eda03d566b_5 e cs :=
  matches_iff check_05eda03d566b_5 e cs
example : tests check_05eda03d566b_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十三条（节选）　鼓励金融机构、地方金融组织参与历史文化名城保护利用项目，创新金融产品和服务，优化金融服务流程，拓宽融资渠道。
政策表述与事项
-/
def check_f7ea3c4dc2b8_43 : Rule := ⟨"", [.encourage], .none, "金融机构、地方金融组织参与历史文化名城保护利用项目，创新金融产品和服务，优化金融服务流程，拓宽融资渠道"⟩
theorem rule_f7ea3c4dc2b8_43 (e : Evidence) (cs : List Claim) :
    review check_f7ea3c4dc2b8_43 e cs = .matchesText ↔ applies check_f7ea3c4dc2b8_43 e cs :=
  matches_iff check_f7ea3c4dc2b8_43 e cs
example : tests check_f7ea3c4dc2b8_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十五条（节选）　鼓励通过引入文博馆所、特色书店、非遗工坊等方式，增强文化和服务功能，保护性利用历史建筑。
政策表述与方式
-/
def check_f7ea3c4dc2b8_45 : Rule := ⟨"", [.encourage], .method "通过引入文博馆所、特色书店、非遗工坊等方式", "增强文化和服务功能，保护性利用历史建筑"⟩
theorem rule_f7ea3c4dc2b8_45 (e : Evidence) (cs : List Claim) :
    review check_f7ea3c4dc2b8_45 e cs = .matchesText ↔ applies check_f7ea3c4dc2b8_45 e cs :=
  matches_iff check_f7ea3c4dc2b8_45 e cs
example : tests check_f7ea3c4dc2b8_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十六条（节选）　支持历史文化名镇、历史文化名村和传统村落的居民从事当地特色手工产业的生产经营等相关活动，促进历史文化名镇、历史文化名村和传统村落原有形态、生活方式的延续传承。
政策表述与事项
-/
def check_f7ea3c4dc2b8_46 : Rule := ⟨"", [.support], .none, "历史文化名镇、历史文化名村和传统村落的居民从事当地特色手工产业的生产经营等相关活动，促进历史文化名镇、历史文化名村和传统村落原有形态、生活方式的延续传承"⟩
theorem rule_f7ea3c4dc2b8_46 (e : Evidence) (cs : List Claim) :
    review check_f7ea3c4dc2b8_46 e cs = .matchesText ↔ applies check_f7ea3c4dc2b8_46 e cs :=
  matches_iff check_f7ea3c4dc2b8_46 e cs
example : tests check_f7ea3c4dc2b8_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十七条（节选）　鼓励和支持高等院校、中等职业学校以及社会力量开设相关课程，培养专业技术人才。
政策表述与事项
-/
def check_f7ea3c4dc2b8_47 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、中等职业学校以及社会力量开设相关课程，培养专业技术人才"⟩
theorem rule_f7ea3c4dc2b8_47 (e : Evidence) (cs : List Claim) :
    review check_f7ea3c4dc2b8_47 e cs = .matchesText ↔ applies check_f7ea3c4dc2b8_47 e cs :=
  matches_iff check_f7ea3c4dc2b8_47 e cs
example : tests check_f7ea3c4dc2b8_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十条（节选）　鼓励和支持运用新技术、新工艺、新装备推进反餐饮浪费工作，将信息技术、物联网、人工智能和现代餐饮管理相结合，推进智慧食堂、智慧餐厅建设，提高节约用餐管理数字化、智能化水平。
政策表述与事项
-/
def check_30883d445a01_10 : Rule := ⟨"", [.encourage, .support], .none, "运用新技术、新工艺、新装备推进反餐饮浪费工作，将信息技术、物联网、人工智能和现代餐饮管理相结合，推进智慧食堂、智慧餐厅建设，提高节约用餐管理数字化、智能化水平"⟩
theorem rule_30883d445a01_10 (e : Evidence) (cs : List Claim) :
    review check_30883d445a01_10 e cs = .matchesText ↔ applies check_30883d445a01_10 e cs :=
  matches_iff check_30883d445a01_10 e cs
example : tests check_30883d445a01_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十四条（节选）　鼓励党员干部担任所在楼栋、单元的楼栋长、单元长，积极发挥党员干部示范表率作用。
政策表述与事项
-/
def check_913c11d90d70_34 : Rule := ⟨"", [.encourage], .none, "党员干部担任所在楼栋、单元的楼栋长、单元长，积极发挥党员干部示范表率作用"⟩
theorem rule_913c11d90d70_34 (e : Evidence) (cs : List Claim) :
    review check_913c11d90d70_34 e cs = .matchesText ↔ applies check_913c11d90d70_34 e cs :=
  matches_iff check_913c11d90d70_34 e cs
example : tests check_913c11d90d70_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十二条（节选）　鼓励社区工作人员参加社会工作培训和资格考试，对获得社会工作职业资格证书的给予职业津贴。
政策表述与事项
-/
def check_913c11d90d70_42 : Rule := ⟨"", [.encourage], .none, "社区工作人员参加社会工作培训和资格考试，对获得社会工作职业资格证书的给予职业津贴"⟩
theorem rule_913c11d90d70_42 (e : Evidence) (cs : List Claim) :
    review check_913c11d90d70_42 e cs = .matchesText ↔ applies check_913c11d90d70_42 e cs :=
  matches_iff check_913c11d90d70_42 e cs
example : tests check_913c11d90d70_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第七条（节选）　鼓励和支持供热经营企业规模化经营，加强供热基础设施建设，提高供热保障能力。
政策表述与事项
-/
def check_50454684dd2d_7 : Rule := ⟨"", [.encourage, .support], .none, "供热经营企业规模化经营，加强供热基础设施建设，提高供热保障能力"⟩
theorem rule_50454684dd2d_7 (e : Evidence) (cs : List Claim) :
    review check_50454684dd2d_7 e cs = .matchesText ↔ applies check_50454684dd2d_7 e cs :=
  matches_iff check_50454684dd2d_7 e cs
example : tests check_50454684dd2d_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十八条（节选）　鼓励经营企业拓宽城市公共汽电车乘车费用支付渠道，为乘客提供安全、便捷、多元化的乘车费用支付方式。
政策表述与事项
-/
def check_73c706626289_28 : Rule := ⟨"", [.encourage], .none, "经营企业拓宽城市公共汽电车乘车费用支付渠道，为乘客提供安全、便捷、多元化的乘车费用支付方式"⟩
theorem rule_73c706626289_28 (e : Evidence) (cs : List Claim) :
    review check_73c706626289_28 e cs = .matchesText ↔ applies check_73c706626289_28 e cs :=
  matches_iff check_73c706626289_28 e cs
example : tests check_73c706626289_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第六条（节选）　鼓励社会公众依法组成房屋安全志愿服务组织，参与房屋使用安全巡查、检查等活动，协助做好房屋使用安全宣传、教育和发现、纠正违法行为等工作。
政策表述与事项
-/
def check_f9676546c285_6 : Rule := ⟨"", [.encourage], .none, "社会公众依法组成房屋安全志愿服务组织，参与房屋使用安全巡查、检查等活动，协助做好房屋使用安全宣传、教育和发现、纠正违法行为等工作"⟩
theorem rule_f9676546c285_6 (e : Evidence) (cs : List Claim) :
    review check_f9676546c285_6 e cs = .matchesText ↔ applies check_f9676546c285_6 e cs :=
  matches_iff check_f9676546c285_6 e cs
example : tests check_f9676546c285_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第六条（节选）　支持在新经济组织、新社会组织、新就业群体等新领域建立妇联组织，在社区、村屯、居民小区、村民小组等成立妇女基层组织，畅通妇女联合会服务渠道，提升服务质量和效能。
政策表述与事项
-/
def check_9f45e7c83c59_6 : Rule := ⟨"", [.support], .none, "在新经济组织、新社会组织、新就业群体等新领域建立妇联组织，在社区、村屯、居民小区、村民小组等成立妇女基层组织，畅通妇女联合会服务渠道，提升服务质量和效能"⟩
theorem rule_9f45e7c83c59_6 (e : Evidence) (cs : List Claim) :
    review check_9f45e7c83c59_6 e cs = .matchesText ↔ applies check_9f45e7c83c59_6 e cs :=
  matches_iff check_9f45e7c83c59_6 e cs
example : tests check_9f45e7c83c59_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第二十六条（节选）　支持基础设施和公共服务完善、冰雪旅游产品丰富的景区、度假区，培育和建设国家级冰雪主题景区和度假区。
政策表述与事项
-/
def check_a355a167776d_26 : Rule := ⟨"", [.support], .none, "基础设施和公共服务完善、冰雪旅游产品丰富的景区、度假区，培育和建设国家级冰雪主题景区和度假区"⟩
theorem rule_a355a167776d_26 (e : Evidence) (cs : List Claim) :
    review check_a355a167776d_26 e cs = .matchesText ↔ applies check_a355a167776d_26 e cs :=
  matches_iff check_a355a167776d_26 e cs
example : tests check_a355a167776d_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十条（节选）　支持文化演出场所、博物馆体系建设和展示服务，推进文物保护、非物质文化遗产和本地优秀传统文化传承与旅游融合发展。
政策表述与事项
-/
def check_a355a167776d_30 : Rule := ⟨"", [.support], .none, "文化演出场所、博物馆体系建设和展示服务，推进文物保护、非物质文化遗产和本地优秀传统文化传承与旅游融合发展"⟩
theorem rule_a355a167776d_30 (e : Evidence) (cs : List Claim) :
    review check_a355a167776d_30 e cs = .matchesText ↔ applies check_a355a167776d_30 e cs :=
  matches_iff check_a355a167776d_30 e cs
example : tests check_a355a167776d_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十五条（节选）　鼓励和支持依托大型会议、博览交易、文艺演出、体育赛事、科技交流、文化节庆等活动，开发特色会展旅游产品，促进会展旅游产业发展。
政策表述与事项
-/
def check_a355a167776d_35 : Rule := ⟨"", [.encourage, .support], .none, "依托大型会议、博览交易、文艺演出、体育赛事、科技交流、文化节庆等活动，开发特色会展旅游产品，促进会展旅游产业发展"⟩
theorem rule_a355a167776d_35 (e : Evidence) (cs : List Claim) :
    review check_a355a167776d_35 e cs = .matchesText ↔ applies check_a355a167776d_35 e cs :=
  matches_iff check_a355a167776d_35 e cs
example : tests check_a355a167776d_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第三十八条（节选）　鼓励和支持旅游商品创意研发，将具有本地特色的工艺品、纪念衍生品、文化科技创意产品等打造成知名旅游商品品牌；
政策表述与事项
-/
def check_a355a167776d_38 : Rule := ⟨"", [.encourage, .support], .none, "旅游商品创意研发，将具有本地特色的工艺品、纪念衍生品、文化科技创意产品等打造成知名旅游商品品牌"⟩
theorem rule_a355a167776d_38 (e : Evidence) (cs : List Claim) :
    review check_a355a167776d_38 e cs = .matchesText ↔ applies check_a355a167776d_38 e cs :=
  matches_iff check_a355a167776d_38 e cs
example : tests check_a355a167776d_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十六条（节选）　支持旅行社参与政府采购和服务外包，接受国家机关、企事业单位和社会团体的委托，为有关公务活动提供交通、住宿、餐饮、会议、展览等服务。
政策表述与事项
-/
def check_a355a167776d_46 : Rule := ⟨"", [.support], .none, "旅行社参与政府采购和服务外包，接受国家机关、企事业单位和社会团体的委托，为有关公务活动提供交通、住宿、餐饮、会议、展览等服务"⟩
theorem rule_a355a167776d_46 (e : Evidence) (cs : List Claim) :
    review check_a355a167776d_46 e cs = .matchesText ↔ applies check_a355a167776d_46 e cs :=
  matches_iff check_a355a167776d_46 e cs
example : tests check_a355a167776d_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第十七条（节选）　鼓励和支持社会力量投资建设、改造、经营公共停车场，促进停车场产业化发展。
政策表述与事项
-/
def check_a13915b9f595_17 : Rule := ⟨"", [.encourage, .support], .none, "社会力量投资建设、改造、经营公共停车场，促进停车场产业化发展"⟩
theorem rule_a13915b9f595_17 (e : Evidence) (cs : List Claim) :
    review check_a13915b9f595_17 e cs = .matchesText ↔ applies check_a13915b9f595_17 e cs :=
  matches_iff check_a13915b9f595_17 e cs
example : tests check_a13915b9f595_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第五条（节选）　鼓励、支持发明和采用先进的节约用水新技术、新工艺，大力推行节约用水措施，发展节水型工业、农业和服务业，建立节水型社会。
政策表述与事项
-/
def check_16ca5008cc00_5 : Rule := ⟨"", [.encourage, .support], .none, "发明和采用先进的节约用水新技术、新工艺，大力推行节约用水措施，发展节水型工业、农业和服务业，建立节水型社会"⟩
theorem rule_16ca5008cc00_5 (e : Evidence) (cs : List Claim) :
    review check_16ca5008cc00_5 e cs = .matchesText ↔ applies check_16ca5008cc00_5 e cs :=
  matches_iff check_16ca5008cc00_5 e cs
example : tests check_16ca5008cc00_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第六条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品。
政策表述与事项
-/
def check_efdbfeede6b7_6 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品"⟩
theorem rule_efdbfeede6b7_6 (e : Evidence) (cs : List Claim) :
    review check_efdbfeede6b7_6 e cs = .matchesText ↔ applies check_efdbfeede6b7_6 e cs :=
  matches_iff check_efdbfeede6b7_6 e cs
example : tests check_efdbfeede6b7_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第三十五条（节选）　鼓励和支持生活垃圾处理的科技创新，推动生活垃圾源头减量、分类投放、无害化处置以及再生资源利用等新技术、新工艺的引进、研发与应用。
政策表述与事项
-/
def check_37a5d2476fb6_35 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处理的科技创新，推动生活垃圾源头减量、分类投放、无害化处置以及再生资源利用等新技术、新工艺的引进、研发与应用"⟩
theorem rule_37a5d2476fb6_35 (e : Evidence) (cs : List Claim) :
    review check_37a5d2476fb6_35 e cs = .matchesText ↔ applies check_37a5d2476fb6_35 e cs :=
  matches_iff check_37a5d2476fb6_35 e cs
example : tests check_37a5d2476fb6_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第七条（节选）　鼓励和支持各类产业园区在知识产权保护工作机制、知识产权转移转化和运营模式等方面进行探索创新，先行先试，发挥示范引领作用。
政策表述与事项
-/
def check_1aab154be14b_7 : Rule := ⟨"", [.encourage, .support], .none, "各类产业园区在知识产权保护工作机制、知识产权转移转化和运营模式等方面进行探索创新，先行先试，发挥示范引领作用"⟩
theorem rule_1aab154be14b_7 (e : Evidence) (cs : List Claim) :
    review check_1aab154be14b_7 e cs = .matchesText ↔ applies check_1aab154be14b_7 e cs :=
  matches_iff check_1aab154be14b_7 e cs
example : tests check_1aab154be14b_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第二十八条（节选）　鼓励知识产权服务机构开展知识产权转化运用服务，盘活企业、高等院校、科研机构等创新主体的存量专利。
政策表述与事项
-/
def check_1aab154be14b_28 : Rule := ⟨"", [.encourage], .none, "知识产权服务机构开展知识产权转化运用服务，盘活企业、高等院校、科研机构等创新主体的存量专利"⟩
theorem rule_1aab154be14b_28 (e : Evidence) (cs : List Claim) :
    review check_1aab154be14b_28 e cs = .matchesText ↔ applies check_1aab154be14b_28 e cs :=
  matches_iff check_1aab154be14b_28 e cs
example : tests check_1aab154be14b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第三十九条（节选）　鼓励依法设立知识产权基金，推动社会资本参与知识产权运用转化项目的投资、融资等活动。
政策表述与事项
-/
def check_1aab154be14b_39 : Rule := ⟨"", [.encourage], .none, "依法设立知识产权基金，推动社会资本参与知识产权运用转化项目的投资、融资等活动"⟩
theorem rule_1aab154be14b_39 (e : Evidence) (cs : List Claim) :
    review check_1aab154be14b_39 e cs = .matchesText ↔ applies check_1aab154be14b_39 e cs :=
  matches_iff check_1aab154be14b_39 e cs
example : tests check_1aab154be14b_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第四十三条（节选）　鼓励行业协会、商会以及产业联盟等组织强化自律管理，建立健全知识产权自律公约，提供宣传培训、人才培养、信息咨询、纠纷调解等服务。
政策表述与事项
-/
def check_1aab154be14b_43 : Rule := ⟨"", [.encourage], .none, "行业协会、商会以及产业联盟等组织强化自律管理，建立健全知识产权自律公约，提供宣传培训、人才培养、信息咨询、纠纷调解等服务"⟩
theorem rule_1aab154be14b_43 (e : Evidence) (cs : List Claim) :
    review check_1aab154be14b_43 e cs = .matchesText ↔ applies check_1aab154be14b_43 e cs :=
  matches_iff check_1aab154be14b_43 e cs
example : tests check_1aab154be14b_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第四十八条（节选）　鼓励和支持高等院校加强知识产权人才培养，培育复合型、应用型、国际化知识产权人才。
政策表述与事项
-/
def check_1aab154be14b_48 : Rule := ⟨"", [.encourage, .support], .none, "高等院校加强知识产权人才培养，培育复合型、应用型、国际化知识产权人才"⟩
theorem rule_1aab154be14b_48 (e : Evidence) (cs : List Claim) :
    review check_1aab154be14b_48 e cs = .matchesText ↔ applies check_1aab154be14b_48 e cs :=
  matches_iff check_1aab154be14b_48 e cs
example : tests check_1aab154be14b_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文节选
第四十九条（节选）　鼓励公证机构创新公证服务方式，优化服务知识产权保护的公证流程，依托电子签名、数据加密等技术为申请人提供远程公证服务。
政策表述与事项
-/
def check_1aab154be14b_49 : Rule := ⟨"", [.encourage], .none, "公证机构创新公证服务方式，优化服务知识产权保护的公证流程，依托电子签名、数据加密等技术为申请人提供远程公证服务"⟩
theorem rule_1aab154be14b_49 (e : Evidence) (cs : List Claim) :
    review check_1aab154be14b_49 e cs = .matchesText ↔ applies check_1aab154be14b_49 e cs :=
  matches_iff check_1aab154be14b_49 e cs
example : tests check_1aab154be14b_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第十条（节选）　鼓励单位和个人通过捐赠、志愿服务等方式，参与社会急救医疗活动。
政策表述与事项
-/
def check_ce4d30c74586_10 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、志愿服务等方式，参与社会急救医疗活动"⟩
theorem rule_ce4d30c74586_10 (e : Evidence) (cs : List Claim) :
    review check_ce4d30c74586_10 e cs = .matchesText ↔ applies check_ce4d30c74586_10 e cs :=
  matches_iff check_ce4d30c74586_10 e cs
example : tests check_ce4d30c74586_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十三条（节选）　鼓励医疗机构、医学行业协会、医学科研机构等具备培训能力的单位提供急救培训服务，并建立培训台账，如实记录培训师资、对象和内容等信息。
政策表述与事项
-/
def check_ce4d30c74586_33 : Rule := ⟨"", [.encourage], .none, "医疗机构、医学行业协会、医学科研机构等具备培训能力的单位提供急救培训服务，并建立培训台账，如实记录培训师资、对象和内容等信息"⟩
theorem rule_ce4d30c74586_33 (e : Evidence) (cs : List Claim) :
    review check_ce4d30c74586_33 e cs = .matchesText ↔ applies check_ce4d30c74586_33 e cs :=
  matches_iff check_ce4d30c74586_33 e cs
example : tests check_ce4d30c74586_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十四条（节选）　鼓励生产经营单位将急救培训纳入本单位生产安全事故应急救援预案，组织有关人员参加急救培训，提高生产安全事故发生后的急救处置能力。
政策表述与事项
-/
def check_ce4d30c74586_34 : Rule := ⟨"", [.encourage], .none, "生产经营单位将急救培训纳入本单位生产安全事故应急救援预案，组织有关人员参加急救培训，提高生产安全事故发生后的急救处置能力"⟩
theorem rule_ce4d30c74586_34 (e : Evidence) (cs : List Claim) :
    review check_ce4d30c74586_34 e cs = .matchesText ↔ applies check_ce4d30c74586_34 e cs :=
  matches_iff check_ce4d30c74586_34 e cs
example : tests check_ce4d30c74586_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第三十六条（节选）　鼓励医疗卫生人员、经过急救培训的人员积极参与公共场所急救服务，在院前医疗急救人员到达前对患者实施紧急现场救护，其紧急现场救护行为依法受到保护。
政策表述与事项
-/
def check_ce4d30c74586_36 : Rule := ⟨"", [.encourage], .none, "医疗卫生人员、经过急救培训的人员积极参与公共场所急救服务，在院前医疗急救人员到达前对患者实施紧急现场救护，其紧急现场救护行为依法受到保护"⟩
theorem rule_ce4d30c74586_36 (e : Evidence) (cs : List Claim) :
    review check_ce4d30c74586_36 e cs = .matchesText ↔ applies check_ce4d30c74586_36 e cs :=
  matches_iff check_ce4d30c74586_36 e cs
example : tests check_ce4d30c74586_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十条（节选）　鼓励和支持农业科学技术的应用研究，传播和普及农业科学技术知识，加快农业科技成果转化和产业化，促进农业科学技术进步，利用农业科学技术引领乡村振兴和农业农村现代化。
政策表述与事项
-/
def check_61cff7ee9619_10 : Rule := ⟨"", [.encourage, .support], .none, "农业科学技术的应用研究，传播和普及农业科学技术知识，加快农业科技成果转化和产业化，促进农业科学技术进步，利用农业科学技术引领乡村振兴和农业农村现代化"⟩
theorem rule_61cff7ee9619_10 (e : Evidence) (cs : List Claim) :
    review check_61cff7ee9619_10 e cs = .matchesText ↔ applies check_61cff7ee9619_10 e cs :=
  matches_iff check_61cff7ee9619_10 e cs
example : tests check_61cff7ee9619_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第十二条（节选）　鼓励企业、高等学校、研究开发机构、社会组织以及科技人员开展基础研究、前沿技术研究和社会公益性技术研究，加强原始创新和关键核心技术攻关。
政策表述与事项
-/
def check_61cff7ee9619_12 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、研究开发机构、社会组织以及科技人员开展基础研究、前沿技术研究和社会公益性技术研究，加强原始创新和关键核心技术攻关"⟩
theorem rule_61cff7ee9619_12 (e : Evidence) (cs : List Claim) :
    review check_61cff7ee9619_12 e cs = .matchesText ↔ applies check_61cff7ee9619_12 e cs :=
  matches_iff check_61cff7ee9619_12 e cs
example : tests check_61cff7ee9619_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十八条（节选）　鼓励金融机构、金融科技企业以金融科技手段，创新科技金融产品和服务，探索完善普惠科技金融创新模式，有效提升金融服务科技创新企业能力。
政策表述与事项
-/
def check_61cff7ee9619_58 : Rule := ⟨"", [.encourage], .none, "金融机构、金融科技企业以金融科技手段，创新科技金融产品和服务，探索完善普惠科技金融创新模式，有效提升金融服务科技创新企业能力"⟩
theorem rule_61cff7ee9619_58 (e : Evidence) (cs : List Claim) :
    review check_61cff7ee9619_58 e cs = .matchesText ↔ applies check_61cff7ee9619_58 e cs :=
  matches_iff check_61cff7ee9619_58 e cs
example : tests check_61cff7ee9619_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十九条（节选）　鼓励社会资本依法设立创业投资基金、并购投资基金、产业投资基金等股权投资基金，开展创业、产业投资。
政策表述与事项
-/
def check_61cff7ee9619_59 : Rule := ⟨"", [.encourage], .none, "社会资本依法设立创业投资基金、并购投资基金、产业投资基金等股权投资基金，开展创业、产业投资"⟩
theorem rule_61cff7ee9619_59 (e : Evidence) (cs : List Claim) :
    review check_61cff7ee9619_59 e cs = .matchesText ↔ applies check_61cff7ee9619_59 e cs :=
  matches_iff check_61cff7ee9619_59 e cs
example : tests check_61cff7ee9619_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第六十七条（节选）　支持本行政区域内创新主体按照东北振兴和哈长城市群等国家战略的布局部署，加强与相邻区域创新合作。
政策表述与事项
-/
def check_61cff7ee9619_67 : Rule := ⟨"", [.support], .none, "本行政区域内创新主体按照东北振兴和哈长城市群等国家战略的布局部署，加强与相邻区域创新合作"⟩
theorem rule_61cff7ee9619_67 (e : Evidence) (cs : List Claim) :
    review check_61cff7ee9619_67 e cs = .matchesText ↔ applies check_61cff7ee9619_67 e cs :=
  matches_iff check_61cff7ee9619_67 e cs
example : tests check_61cff7ee9619_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十条（节选）　倡导赡养人为有走失风险的老年人配备信息卡、信息定位工具等防走失物品。
政策表述与事项
-/
def check_9463d9cc8fa7_10 : Rule := ⟨"", [.advocate], .none, "赡养人为有走失风险的老年人配备信息卡、信息定位工具等防走失物品"⟩
theorem rule_9463d9cc8fa7_10 (e : Evidence) (cs : List Claim) :
    review check_9463d9cc8fa7_10 e cs = .matchesText ↔ applies check_9463d9cc8fa7_10 e cs :=
  matches_iff check_9463d9cc8fa7_10 e cs
example : tests check_9463d9cc8fa7_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三十七条（节选）　鼓励有条件的地区和单位建设雨雪收集设施，科学开发利用雨水、雪水资源，减少常规水使用量。
政策表述与资格
-/
def check_3cc866b87cd9_37 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区和单位建设雨雪收集设施，科学开发利用雨水、雪水资源，减少常规水使用量"⟩
theorem rule_3cc866b87cd9_37 (e : Evidence) (cs : List Claim) :
    review check_3cc866b87cd9_37 e cs = .matchesText ↔ applies check_3cc866b87cd9_37 e cs :=
  matches_iff check_3cc866b87cd9_37 e cs
example : tests check_3cc866b87cd9_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十条（节选）　鼓励开发、利用新能源和可再生能源，培育和规范节能技术市场，促进节能产品的产业化。
政策表述与事项
-/
def check_a3affde58831_20 : Rule := ⟨"", [.encourage], .none, "开发、利用新能源和可再生能源，培育和规范节能技术市场，促进节能产品的产业化"⟩
theorem rule_a3affde58831_20 (e : Evidence) (cs : List Claim) :
    review check_a3affde58831_20 e cs = .matchesText ↔ applies check_a3affde58831_20 e cs :=
  matches_iff check_a3affde58831_20 e cs
example : tests check_a3affde58831_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十条（节选）　鼓励社区社会组织积极参与社区服务，加强与居民互动，培育社区文化，促进社区和谐。
政策表述与事项
-/
def check_f05c7bb461dc_20 : Rule := ⟨"", [.encourage], .none, "社区社会组织积极参与社区服务，加强与居民互动，培育社区文化，促进社区和谐"⟩
theorem rule_f05c7bb461dc_20 (e : Evidence) (cs : List Claim) :
    review check_f05c7bb461dc_20 e cs = .matchesText ↔ applies check_f05c7bb461dc_20 e cs :=
  matches_iff check_f05c7bb461dc_20 e cs
example : tests check_f05c7bb461dc_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第十三条（节选）　鼓励快递企业及其他企业在高等院校、商业区等区域，设置符合邮政行业标准的智能快件箱等自助服务设施。
政策表述与事项
-/
def check_ecc38452e79c_13 : Rule := ⟨"", [.encourage], .none, "快递企业及其他企业在高等院校、商业区等区域，设置符合邮政行业标准的智能快件箱等自助服务设施"⟩
theorem rule_ecc38452e79c_13 (e : Evidence) (cs : List Claim) :
    review check_ecc38452e79c_13 e cs = .matchesText ↔ applies check_ecc38452e79c_13 e cs :=
  matches_iff check_ecc38452e79c_13 e cs
example : tests check_ecc38452e79c_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十九条（节选）　鼓励企业、高等院校、科研机构以及其他组织和个人，在汽开区内投资兴办科技研发机构，开展技术创新和科技服务。
政策表述与事项
-/
def check_9a4f77c01dfc_19 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构以及其他组织和个人，在汽开区内投资兴办科技研发机构，开展技术创新和科技服务"⟩
theorem rule_9a4f77c01dfc_19 (e : Evidence) (cs : List Claim) :
    review check_9a4f77c01dfc_19 e cs = .matchesText ↔ applies check_9a4f77c01dfc_19 e cs :=
  matches_iff check_9a4f77c01dfc_19 e cs
example : tests check_9a4f77c01dfc_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十三条（节选）　鼓励高新区内组织和个人采取多种形式创办技术研发中心或产学研联合体，从事技术创新项目的研究开发活动。
政策表述与事项
-/
def check_4604e8b75234_23 : Rule := ⟨"", [.encourage], .none, "高新区内组织和个人采取多种形式创办技术研发中心或产学研联合体，从事技术创新项目的研究开发活动"⟩
theorem rule_4604e8b75234_23 (e : Evidence) (cs : List Claim) :
    review check_4604e8b75234_23 e cs = .matchesText ↔ applies check_4604e8b75234_23 e cs :=
  matches_iff check_4604e8b75234_23 e cs
example : tests check_4604e8b75234_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十四条（节选）　鼓励高新区内的组织和个人进行专利申请、商标注册、软件著作权登记，取得自主知识产权，并对自主知识产权采取保护措施。
政策表述与事项
-/
def check_4604e8b75234_24 : Rule := ⟨"", [.encourage], .none, "高新区内的组织和个人进行专利申请、商标注册、软件著作权登记，取得自主知识产权，并对自主知识产权采取保护措施"⟩
theorem rule_4604e8b75234_24 (e : Evidence) (cs : List Claim) :
    review check_4604e8b75234_24 e cs = .matchesText ↔ applies check_4604e8b75234_24 e cs :=
  matches_iff check_4604e8b75234_24 e cs
example : tests check_4604e8b75234_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十七条（节选）　鼓励企业、高等学校、科研机构以及其他组织和个人，在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者各类专业孵化器，为在孵企业提供创业服务。
政策表述与事项
-/
def check_4604e8b75234_27 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构以及其他组织和个人，在高新区兴办大学科技园、创业园、创业服务中心以及其他形式的综合孵化器或者各类专业孵化器，为在孵企业提供创业服务"⟩
theorem rule_4604e8b75234_27 (e : Evidence) (cs : List Claim) :
    review check_4604e8b75234_27 e cs = .matchesText ↔ applies check_4604e8b75234_27 e cs :=
  matches_iff check_4604e8b75234_27 e cs
example : tests check_4604e8b75234_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十四条（节选）　鼓励高新区内企业和其他市场主体，实行股份期权、利润分享、年薪制和以技术、营销、管理以及其他智力要素参与收益分配的制度。
政策表述与事项
-/
def check_4604e8b75234_34 : Rule := ⟨"", [.encourage], .none, "高新区内企业和其他市场主体，实行股份期权、利润分享、年薪制和以技术、营销、管理以及其他智力要素参与收益分配的制度"⟩
theorem rule_4604e8b75234_34 (e : Evidence) (cs : List Claim) :
    review check_4604e8b75234_34 e cs = .matchesText ↔ applies check_4604e8b75234_34 e cs :=
  matches_iff check_4604e8b75234_34 e cs
example : tests check_4604e8b75234_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十七条（节选）　鼓励高新区内组织和个人在境外投资、融资，开展跨国经营和研究开发活动，进行国际经济、技术、人才的交流与合作。
政策表述与事项
-/
def check_4604e8b75234_37 : Rule := ⟨"", [.encourage], .none, "高新区内组织和个人在境外投资、融资，开展跨国经营和研究开发活动，进行国际经济、技术、人才的交流与合作"⟩
theorem rule_4604e8b75234_37 (e : Evidence) (cs : List Claim) :
    review check_4604e8b75234_37 e cs = .matchesText ↔ applies check_4604e8b75234_37 e cs :=
  matches_iff check_4604e8b75234_37 e cs
example : tests check_4604e8b75234_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
