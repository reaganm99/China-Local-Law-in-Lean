import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十六条（节选）　省人民代表大会选举产生的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_e331197abdc3_66 : Rule :=
  ⟨"省人民代表大会选举产生的省人民代表大会常务委员会主任、副主任、秘书长、委员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_e331197abdc3_66 (e : Evidence) :
    recorded check_e331197abdc3_66 e = true ↔ e.inScope check_e331197abdc3_66.context = true ∧
      e.sameMatter = true ∧ required check_e331197abdc3_66 e :=
  recorded_iff check_e331197abdc3_66 e
example : tests check_e331197abdc3_66 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六十六条（节选）　违反本条例规定，中介机构违规收费、出具虚假证明或者报告、操纵中介服务市场价格、违反业务规范和职业道德、谋取不正当利益、扰乱市场秩序的，由有关行政机关依法查处。
明列经办方与办理记录
-/
def check_3fa898fd068d_66 : Rule :=
  ⟨"违反本条例规定，中介机构违规收费、出具虚假证明或者报告、操纵中介服务市场价格、违反业务规范和职业道德、谋取不正当利益、扰乱市场秩序的，", "有关行政机关", .listed, "依法查处"⟩
theorem rule_3fa898fd068d_66 (e : Evidence) :
    recorded check_3fa898fd068d_66 e = true ↔ e.inScope check_3fa898fd068d_66.context = true ∧
      e.sameMatter = true ∧ required check_3fa898fd068d_66 e :=
  recorded_iff check_3fa898fd068d_66 e
example : tests check_3fa898fd068d_66 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十四条（节选）　代表资格审查报告分别由县级人民代表大会常务委员会和乡级人民代表大会主席团确认，公布代表名单。
明列经办方与办理记录
-/
def check_8cc259167bfe_44 : Rule :=
  ⟨"代表资格审查报告分别", "县级人民代表大会常务委员会和乡级人民代表大会主席团", .listed, "确认，公布代表名单"⟩
theorem rule_8cc259167bfe_44 (e : Evidence) :
    recorded check_8cc259167bfe_44 e = true ↔ e.inScope check_8cc259167bfe_44.context = true ∧
      e.sameMatter = true ∧ required check_8cc259167bfe_44 e :=
  recorded_iff check_8cc259167bfe_44 e
example : tests check_8cc259167bfe_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八十一条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院以及设区的市人民代表大会常务委员会认为省、设区的市人民政府制定的规章同宪法、法律、行政法规和本省地方性法规的规定相抵触的，可以向省人民代表大会常务委员会书面提出进行审查的要求，由有关的专门委员会和常务委员会工作机构进行审查、提出意见。
明列经办方与办理记录
-/
def check_acb76ce5812d_81 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院以及设区的市人民代表大会常务委员会认为省、设区的市人民政府制定的规章同宪法、法律、行政法规和本省地方性法规的规定相抵触的，可以向省人民代表大会常务委员会书面提出进行审查的要求，", "有关的专门委员会和常务委员会工作机构", .listed, "进行审查、提出意见"⟩
theorem rule_acb76ce5812d_81 (e : Evidence) :
    recorded check_acb76ce5812d_81 e = true ↔ e.inScope check_acb76ce5812d_81.context = true ∧
      e.sameMatter = true ∧ required check_acb76ce5812d_81 e :=
  recorded_iff check_acb76ce5812d_81 e
example : tests check_acb76ce5812d_81 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第八十七条（节选）　违反本条例规定，骗取或者以其他不正当手段获取科学技术奖励的，由主管部门按照程序依法撤销奖励，追回奖金，并依法给予处分。
明列经办方与办理记录
-/
def check_cbd3cffa2f55_87 : Rule :=
  ⟨"违反本条例规定，骗取或者以其他不正当手段获取科学技术奖励的，", "主管部门", .listed, "按照程序依法撤销奖励，追回奖金，并依法给予处分"⟩
theorem rule_cbd3cffa2f55_87 (e : Evidence) :
    recorded check_cbd3cffa2f55_87 e = true ↔ e.inScope check_cbd3cffa2f55_87.context = true ∧
      e.sameMatter = true ∧ required check_cbd3cffa2f55_87 e :=
  recorded_iff check_cbd3cffa2f55_87 e
example : tests check_cbd3cffa2f55_87 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第六十三条（节选）　违反本条例规定，城市建设工程项目附属绿化工程的设计方案，未经批准或者未按照批准的设计方案施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
明列经办方与办理记录
-/
def check_9227b2ae6c0c_63 : Rule :=
  ⟨"违反本条例规定，城市建设工程项目附属绿化工程的设计方案，未经批准或者未按照批准的设计方案施工的，", "城市绿化行政主管部门", .listed, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_9227b2ae6c0c_63 (e : Evidence) :
    recorded check_9227b2ae6c0c_63 e = true ↔ e.inScope check_9227b2ae6c0c_63.context = true ∧
      e.sameMatter = true ∧ required check_9227b2ae6c0c_63 e :=
  recorded_iff check_9227b2ae6c0c_63 e
example : tests check_9227b2ae6c0c_63 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第二十四条（节选）　以安排工作方式安置的军士和义务兵，在待安排工作期间，由安置地人民政府按照当地上年度最低工资标准逐月发放生活补助，并按照规定为其缴纳社会保险费。
明列经办方与办理记录
-/
def check_9542cafb405c_24 : Rule :=
  ⟨"以安排工作方式安置的军士和义务兵，在待安排工作期间，", "安置地人民政府", .listed, "按照当地上年度最低工资标准逐月发放生活补助，并按照规定为其缴纳社会保险费"⟩
theorem rule_9542cafb405c_24 (e : Evidence) :
    recorded check_9542cafb405c_24 e = true ↔ e.inScope check_9542cafb405c_24.context = true ∧
      e.sameMatter = true ∧ required check_9542cafb405c_24 e :=
  recorded_iff check_9542cafb405c_24 e
example : tests check_9542cafb405c_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
