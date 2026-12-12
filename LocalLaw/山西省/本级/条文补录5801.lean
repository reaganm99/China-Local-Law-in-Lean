import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十四条（节选）　常务委员会会议期间，常务委员会组成人员5人以上联名，可以向常务委员会书面提出对省人民政府及其所属工作部门、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_091aa65d4696_24 : Rule :=
  ⟨"常务委员会会议期间，常务委员会组成人员5人以上联名，可以向常务委员会", true, .submit, "对省人民政府及其所属工作部门、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_091aa65d4696_24 (e : Evidence) :
    review check_091aa65d4696_24 e = .met ↔ complete check_091aa65d4696_24 e :=
  review_iff check_091aa65d4696_24 e
example : tests check_091aa65d4696_24 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第二十五条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人大常委会负责备案审查的规范性文件存在本条例第二十二条、第二十三条所列情形的，可以向本级人大常委会书面提出审查要求。
书面可选程序核对
-/
def check_53cb005f1437_25 : Rule :=
  ⟨"县级以上人民政府、监察委员会、人民法院、人民检察院认为本级人大常委会负责备案审查的规范性文件存在本条例第二十二条、第二十三条所列情形的，可以向本级人大常委会", true, .submit, "审查要求", false⟩
theorem rule_53cb005f1437_25 (e : Evidence) :
    review check_53cb005f1437_25 e = .met ↔ complete check_53cb005f1437_25 e :=
  review_iff check_53cb005f1437_25 e
example : tests check_53cb005f1437_25 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十九条（节选）　原选区选民五十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免县级的人民代表大会代表的要求。
书面可选程序核对
-/
def check_7c3410b654ad_49 : Rule :=
  ⟨"原选区选民五十人以上联名，可以向县级的人民代表大会常务委员会", true, .submit, "罢免县级的人民代表大会代表的要求", false⟩
theorem rule_7c3410b654ad_49 (e : Evidence) :
    review check_7c3410b654ad_49 e = .met ↔ complete check_7c3410b654ad_49 e :=
  review_iff check_7c3410b654ad_49 e
example : tests check_7c3410b654ad_49 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第三十三条（节选）　邮政企业设置自办网点、代办网点，应当事先书面告知省邮政管理机构。
书面办理要求核对
-/
def check_0a109722ec7b_33 : Rule :=
  ⟨"邮政企业设置自办网点、代办网点，应当事先", false, .inform, "省邮政管理机构", false⟩
theorem rule_0a109722ec7b_33 (e : Evidence) :
    review check_0a109722ec7b_33 e = .met ↔ complete check_0a109722ec7b_33 e :=
  review_iff check_0a109722ec7b_33 e
example : tests check_0a109722ec7b_33 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
