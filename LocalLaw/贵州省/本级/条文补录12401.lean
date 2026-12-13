import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十四条（节选）　省人民代表大会选举的常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的专门委员会组成人员，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_98c09cfc92aa_74 : Rule :=
  ⟨"省人民代表大会选举的常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会的代表，通过的专门委员会组成人员，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_98c09cfc92aa_74 (e : Evidence) :
    recorded check_98c09cfc92aa_74 e = true ↔ e.inScope check_98c09cfc92aa_74.context = true ∧
      e.sameMatter = true ∧ required check_98c09cfc92aa_74 e :=
  recorded_iff check_98c09cfc92aa_74 e
example : tests check_98c09cfc92aa_74 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十条（节选）　职工（代表）大会会议由选举产生的主席团主持。
明列经办方与办理记录
-/
def check_4217b32fbe9f_10 : Rule :=
  ⟨"职工（代表）大会会议", "选举产生的主席团", .listed, "主持"⟩
theorem rule_4217b32fbe9f_10 (e : Evidence) :
    recorded check_4217b32fbe9f_10 e = true ↔ e.inScope check_4217b32fbe9f_10.context = true ∧
      e.sameMatter = true ∧ required check_4217b32fbe9f_10 e :=
  recorded_iff check_4217b32fbe9f_10 e
example : tests check_4217b32fbe9f_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十七条（节选）　职工代表大会代表由工人、技术人员、管理人员、企业领导人员和其他方面的职工组成。
明列经办方与办理记录
-/
def check_4217b32fbe9f_17 : Rule :=
  ⟨"职工代表大会代表", "工人、技术人员、管理人员、企业", .listed, "领导人员和其他方面的职工组成"⟩
theorem rule_4217b32fbe9f_17 (e : Evidence) :
    recorded check_4217b32fbe9f_17 e = true ↔ e.inScope check_4217b32fbe9f_17.context = true ∧
      e.sameMatter = true ∧ required check_4217b32fbe9f_17 e :=
  recorded_iff check_4217b32fbe9f_17 e
example : tests check_4217b32fbe9f_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十三条（节选）　市政公用事业特许经营许可证由省人民政府建设行政主管部门统一印制。
明列经办方与办理记录
-/
def check_68dfe638cb55_33 : Rule :=
  ⟨"市政公用事业特许经营许可证", "省人民政府建设行政主管部门", .listed, "统一印制"⟩
theorem rule_68dfe638cb55_33 (e : Evidence) :
    recorded check_68dfe638cb55_33 e = true ↔ e.inScope check_68dfe638cb55_33.context = true ∧
      e.sameMatter = true ∧ required check_68dfe638cb55_33 e :=
  recorded_iff check_68dfe638cb55_33 e
example : tests check_68dfe638cb55_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第二十二条（节选）　违反本条例第十二条第一款和第十三条第一款规定，由县级以上人民政府国土资源、林业、住房和城乡建设等有关行政主管部门依法查处。
明列经办方与办理记录
-/
def check_4a6f1fae5f98_22 : Rule :=
  ⟨"违反本条例第十二条第一款和第十三条第一款规定，", "县级以上人民政府国土资源、林业、住房和城乡建设等有关行政主管部门", .listed, "依法查处"⟩
theorem rule_4a6f1fae5f98_22 (e : Evidence) :
    recorded check_4a6f1fae5f98_22 e = true ↔ e.inScope check_4a6f1fae5f98_22.context = true ∧
      e.sameMatter = true ∧ required check_4a6f1fae5f98_22 e :=
  recorded_iff check_4a6f1fae5f98_22 e
example : tests check_4a6f1fae5f98_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十四条（节选）　对列入名录的红色资源，有关部门和单位可以根据红色资源保护传承利用的实际并结合专家意见，提出调整建议，由省红色资源保护管理利用工作联席会议审核，报省人民政府核定后公布。
明列经办方与办理记录
-/
def check_de3c6091d0b1_14 : Rule :=
  ⟨"对列入名录的红色资源，有关部门和单位可以根据红色资源保护传承利用的实际并结合专家意见，提出调整建议，", "省红色资源保护管理利用工作联席会议", .listed, "审核，报省人民政府核定后公布"⟩
theorem rule_de3c6091d0b1_14 (e : Evidence) :
    recorded check_de3c6091d0b1_14 e = true ↔ e.inScope check_de3c6091d0b1_14.context = true ∧
      e.sameMatter = true ∧ required check_de3c6091d0b1_14 e :=
  recorded_iff check_de3c6091d0b1_14 e
example : tests check_de3c6091d0b1_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十一条（节选）　对超过单位产品能耗限额标准用能的生产单位，由省人民政府节能主管部门、工业和信息化部门按照权限责令限期治理。
明列经办方与办理记录
-/
def check_ff441e9bcb99_21 : Rule :=
  ⟨"对超过单位产品能耗限额标准用能的生产单位，", "省人民政府节能主管部门、工业和信息化部门", .listed, "按照权限责令限期治理"⟩
theorem rule_ff441e9bcb99_21 (e : Evidence) :
    recorded check_ff441e9bcb99_21 e = true ↔ e.inScope check_ff441e9bcb99_21.context = true ∧
      e.sameMatter = true ∧ required check_ff441e9bcb99_21 e :=
  recorded_iff check_ff441e9bcb99_21 e
example : tests check_ff441e9bcb99_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
