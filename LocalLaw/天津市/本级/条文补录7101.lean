import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第一条（节选）　为了推进和保障中国（天津）自由贸易试验区建设，推动实行更高水平改革开放，根据有关法律、行政法规和《中国（天津）自由贸易试验区总体方案》《进一步深化中国（天津）自由贸易试验区改革开放方案》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa197034e485_1 : Rule :=
  ⟨"推进和保障中国（天津）自由贸易试验区建设", "推动实行更高水平改革开放", [], (some "根据有关法律、行政法规和《中国（天津）自由贸易试验区总体方案》《进一步深化中国（天津）自由贸易试验区改革开放方案》"), (some "结合本市实际")⟩
theorem rule_fa197034e485_1 (e : Evidence) :
    review check_fa197034e485_1 e = .allSupported ↔ aligned check_fa197034e485_1 e :=
  allSupported_iff check_fa197034e485_1 e
example : tests check_fa197034e485_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第一条（节选）　为了全面实施国家创新驱动发展战略，保障和促进天津国家自主创新示范区建设，发挥引领示范和辐射带动作用，实现高质量发展，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3a3560ea55e1_1 : Rule :=
  ⟨"全面实施国家创新驱动发展战略", "保障和促进天津国家自主创新示范区建设", ["发挥引领示范和辐射带动作用", "实现高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_3a3560ea55e1_1 (e : Evidence) :
    review check_3a3560ea55e1_1 e = .allSupported ↔ aligned check_3a3560ea55e1_1 e :=
  allSupported_iff check_3a3560ea55e1_1 e
example : tests check_3a3560ea55e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第一条（节选）　为不断提高专业技术人员和管理人员的专业技术水平和管理水平，促进经济和社会发展，根据国家有关法律、法规，结合我市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3045d1dfb912_1 : Rule :=
  ⟨"不断提高专业技术人员和管理人员的专业技术水平和管理水平", "促进经济和社会发展", [], (some "根据国家有关法律、法规"), (some "结合我市实际情况")⟩
theorem rule_3045d1dfb912_1 (e : Evidence) :
    review check_3045d1dfb912_1 e = .allSupported ↔ aligned check_3045d1dfb912_1 e :=
  allSupported_iff check_3045d1dfb912_1 e
example : tests check_3045d1dfb912_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第一条（节选）　为了鼓励发明创造，推动专利运用，提高创新能力，加快发展新质生产力，促进科学技术进步和经济社会高质量发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e1a026705c4_1 : Rule :=
  ⟨"鼓励发明创造", "推动专利运用", ["提高创新能力", "加快发展新质生产力", "促进科学技术进步和经济社会高质量发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2e1a026705c4_1 (e : Evidence) :
    review check_2e1a026705c4_1 e = .allSupported ↔ aligned check_2e1a026705c4_1 e :=
  allSupported_iff check_2e1a026705c4_1 e
example : tests check_2e1a026705c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第一条（节选）　为推动本市义务植树，加快绿化进程，保护和改善生态环境，促进经济和社会发展，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_89eb8488d368_1 : Rule :=
  ⟨"推动本市义务植树", "加快绿化进程", ["保护和改善生态环境", "促进经济和社会发展"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_89eb8488d368_1 (e : Evidence) :
    review check_89eb8488d368_1 e = .allSupported ↔ aligned check_89eb8488d368_1 e :=
  allSupported_iff check_89eb8488d368_1 e
example : tests check_89eb8488d368_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第一条（节选）　为加强乡、民族乡、镇人民代表大会的建设，保证其依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》以及其他有关法律、法规的规定，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_97138df545c7_1 : Rule :=
  ⟨"加强乡、民族乡、镇人民代表大会的建设", "保证其依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》以及其他有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_97138df545c7_1 (e : Evidence) :
    review check_97138df545c7_1 e = .allSupported ↔ aligned check_97138df545c7_1 e :=
  allSupported_iff check_97138df545c7_1 e
example : tests check_97138df545c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8975c7c9aa4_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快实现农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a8975c7c9aa4_1 (e : Evidence) :
    review check_a8975c7c9aa4_1 e = .allSupported ↔ aligned check_a8975c7c9aa4_1 e :=
  allSupported_iff check_a8975c7c9aa4_1 e
example : tests check_a8975c7c9aa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c412e2e5f2d1_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "提高产品质量水平", ["保护消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》和有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_c412e2e5f2d1_1 (e : Evidence) :
    review check_c412e2e5f2d1_1 e = .allSupported ↔ aligned check_c412e2e5f2d1_1 e :=
  allSupported_iff check_c412e2e5f2d1_1 e
example : tests check_c412e2e5f2d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第一条（节选）　为了做好市人民代表大会代表建议、批评和意见工作，充分发挥代表作用，支持和保障代表依法行使职权，扎实推进全过程人民民主，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6d1388a5ca37_1 : Rule :=
  ⟨"做好市人民代表大会代表建议、批评和意见工作", "充分发挥代表作用", ["支持和保障代表依法行使职权", "扎实推进全过程人民民主"], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定"), (some "结合本市实际情况")⟩
theorem rule_6d1388a5ca37_1 (e : Evidence) :
    review check_6d1388a5ca37_1 e = .allSupported ↔ aligned check_6d1388a5ca37_1 e :=
  allSupported_iff check_6d1388a5ca37_1 e
example : tests check_6d1388a5ca37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第一条（节选）　为了做好市人民代表大会代表议案工作，充分发挥代表作用，支持和保障代表依法行使职权，扎实推进全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》以及其他有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8b7fb74b7800_1 : Rule :=
  ⟨"做好市人民代表大会代表议案工作", "充分发挥代表作用", ["支持和保障代表依法行使职权", "扎实推进全过程人民民主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》以及其他有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_8b7fb74b7800_1 (e : Evidence) :
    review check_8b7fb74b7800_1 e = .allSupported ↔ aligned check_8b7fb74b7800_1 e :=
  allSupported_iff check_8b7fb74b7800_1 e
example : tests check_8b7fb74b7800_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第一条（节选）　为了保障天津市人民代表大会常务委员会（以下简称市人大常委会）依法行使任免权，规范任免程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律和其他有关规定，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_989fe93b7488_1 : Rule :=
  ⟨"保障天津市人民代表大会常务委员会（以下简称市人大常委会）依法行使任免权", "规范任免程序", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律和其他有关规定"), (some "结合本市实际情况")⟩
theorem rule_989fe93b7488_1 (e : Evidence) :
    review check_989fe93b7488_1 e = .allSupported ↔ aligned check_989fe93b7488_1 e :=
  allSupported_iff check_989fe93b7488_1 e
example : tests check_989fe93b7488_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第一条（节选）　为了推动和规范公示地方性法规案活动，促进地方立法的民主化、科学化，提高立法质量，根据《天津市地方性法规制定条例》的有关规定，制定本办法。
并列立法目的与制定依据
-/
def check_732543c7aafd_1 : Rule :=
  ⟨"推动和规范公示地方性法规案活动", "促进地方立法的民主化、科学化", ["提高立法质量"], (some "根据《天津市地方性法规制定条例》的有关规定"), none⟩
theorem rule_732543c7aafd_1 (e : Evidence) :
    review check_732543c7aafd_1 e = .allSupported ↔ aligned check_732543c7aafd_1 e :=
  allSupported_iff check_732543c7aafd_1 e
example : tests check_732543c7aafd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第一条（节选）　为了保障市和区人民代表大会常务委员会（以下简称人大常委会）依法行使听取和审议本级人民政府、监察委员会、人民法院和人民检察院专项工作报告的职权，提高审议质量，增强监督实效，根据《中华人民共和国各级人民代表大会常务委员会监督法》及有关法律，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_cbb8d993db2b_1 : Rule :=
  ⟨"保障市和区人民代表大会常务委员会（以下简称人大常委会）依法行使听取和审议本级人民政府、监察委员会、人民法院和人民检察院专项工作报告的职权", "提高审议质量", ["增强监督实效"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》及有关法律"), (some "结合本市实际")⟩
theorem rule_cbb8d993db2b_1 (e : Evidence) :
    review check_cbb8d993db2b_1 e = .allSupported ↔ aligned check_cbb8d993db2b_1 e :=
  allSupported_iff check_cbb8d993db2b_1 e
example : tests check_cbb8d993db2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第一条（节选）　为了规范市和区人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，根据宪法、立法法、监督法等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c36f6d1d318_1 : Rule :=
  ⟨"规范市和区人民代表大会常务委员会规范性文件备案审查工作", "加强对规范性文件的监督", ["提高规范性文件质量", "维护宪法、法律权威"], (some "根据宪法、立法法、监督法等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本市实际")⟩
theorem rule_0c36f6d1d318_1 (e : Evidence) :
    review check_0c36f6d1d318_1 e = .allSupported ↔ aligned check_0c36f6d1d318_1 e :=
  allSupported_iff check_0c36f6d1d318_1 e
example : tests check_0c36f6d1d318_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第一条（节选）　为了加强和规范市人民代表大会常务委员会执法检查工作，增强监督实效，保证法律、法规在本市的遵守和执行，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_9b878f7b56ad_1 : Rule :=
  ⟨"加强和规范市人民代表大会常务委员会执法检查工作", "增强监督实效", ["保证法律、法规在本市的遵守和执行"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定"), (some "结合本市实际情况")⟩
theorem rule_9b878f7b56ad_1 (e : Evidence) :
    review check_9b878f7b56ad_1 e = .allSupported ↔ aligned check_9b878f7b56ad_1 e :=
  allSupported_iff check_9b878f7b56ad_1 e
example : tests check_9b878f7b56ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第一条（节选）　为了加强市人民代表大会常务委员会同市人民代表大会代表的联系，支持和保障市人民代表大会代表依法履职，充分发挥市人民代表大会代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_a6680a482672_1 : Rule :=
  ⟨"加强市人民代表大会常务委员会同市人民代表大会代表的联系", "支持和保障市人民代表大会代表依法履职", ["充分发挥市人民代表大会代表作用"], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律的规定"), (some "结合本市实际")⟩
theorem rule_a6680a482672_1 (e : Evidence) :
    review check_a6680a482672_1 e = .allSupported ↔ aligned check_a6680a482672_1 e :=
  allSupported_iff check_a6680a482672_1 e
example : tests check_a6680a482672_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第一条（节选）　为了推进企业民主管理，保障职工参与企业民主管理的权利，发展和谐劳动关系，促进企业持续健康发展，依照有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4b0d181c5d4e_1 : Rule :=
  ⟨"推进企业民主管理", "保障职工参与企业民主管理的权利", ["发展和谐劳动关系", "促进企业持续健康发展"], (some "依照有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_4b0d181c5d4e_1 (e : Evidence) :
    review check_4b0d181c5d4e_1 e = .allSupported ↔ aligned check_4b0d181c5d4e_1 e :=
  allSupported_iff check_4b0d181c5d4e_1 e
example : tests check_4b0d181c5d4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第一条（节选）　为了加强本市住房公积金管理，维护住房公积金所有者的合法权益，根据国家有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_545467a8a381_1 : Rule :=
  ⟨"加强本市住房公积金管理", "维护住房公积金所有者的合法权益", [], (some "根据国家有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_545467a8a381_1 (e : Evidence) :
    review check_545467a8a381_1 e = .allSupported ↔ aligned check_545467a8a381_1 e :=
  allSupported_iff check_545467a8a381_1 e
example : tests check_545467a8a381_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第一条（节选）　为了促进本市商业持续健康发展，繁荣城乡经济，方便群众生活，维护市场秩序，营造商业发展的良好环境，根据国家有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_40171d116b14_1 : Rule :=
  ⟨"促进本市商业持续健康发展", "繁荣城乡经济", ["方便群众生活", "维护市场秩序", "营造商业发展的良好环境"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_40171d116b14_1 (e : Evidence) :
    review check_40171d116b14_1 e = .allSupported ↔ aligned check_40171d116b14_1 e :=
  allSupported_iff check_40171d116b14_1 e
example : tests check_40171d116b14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第一条（节选）　为了发挥大数据促进经济发展、服务改善民生、完善社会治理的作用，培育壮大战略性新兴产业，加快构建数字经济和智慧城市，根据法律和国家有关规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2523c83fab3b_1 : Rule :=
  ⟨"发挥大数据促进经济发展、服务改善民生、完善社会治理的作用", "培育壮大战略性新兴产业", ["加快构建数字经济和智慧城市"], (some "根据法律和国家有关规定"), (some "结合本市实际情况")⟩
theorem rule_2523c83fab3b_1 (e : Evidence) :
    review check_2523c83fab3b_1 e = .allSupported ↔ aligned check_2523c83fab3b_1 e :=
  allSupported_iff check_2523c83fab3b_1 e
example : tests check_2523c83fab3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第一条（节选）　为了促进智能制造发展，落实制造业立市战略，增强全国先进制造研发基地核心竞争力，推动高质量发展，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_e318fffd971c_1 : Rule :=
  ⟨"促进智能制造发展", "落实制造业立市战略", ["增强全国先进制造研发基地核心竞争力", "推动高质量发展"], none, (some "结合本市实际")⟩
theorem rule_e318fffd971c_1 (e : Evidence) :
    review check_e318fffd971c_1 e = .allSupported ↔ aligned check_e318fffd971c_1 e :=
  allSupported_iff check_e318fffd971c_1 e
example : tests check_e318fffd971c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第一条（节选）　为了促进海水淡化产业高质量发展，推动海水淡化规模化利用，建设现代海洋城市，根据有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7dd19bbaff8f_1 : Rule :=
  ⟨"促进海水淡化产业高质量发展", "推动海水淡化规模化利用", ["建设现代海洋城市"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7dd19bbaff8f_1 (e : Evidence) :
    review check_7dd19bbaff8f_1 e = .allSupported ↔ aligned check_7dd19bbaff8f_1 e :=
  allSupported_iff check_7dd19bbaff8f_1 e
example : tests check_7dd19bbaff8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提升市民素质和社会文明程度，促进社会主义精神文明建设，建设文明幸福的现代化天津，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_11b3d906f18f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "提升市民素质和社会文明程度", ["促进社会主义精神文明建设", "建设文明幸福的现代化天津"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_11b3d906f18f_1 (e : Evidence) :
    review check_11b3d906f18f_1 e = .allSupported ↔ aligned check_11b3d906f18f_1 e :=
  allSupported_iff check_11b3d906f18f_1 e
example : tests check_11b3d906f18f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第一条（节选）　为了实施全民健身国家战略，构建全民健身公共服务体系，促进全民健身与全民健康深度融合，根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccea61a72eec_1 : Rule :=
  ⟨"实施全民健身国家战略", "构建全民健身公共服务体系", ["促进全民健身与全民健康深度融合"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ccea61a72eec_1 (e : Evidence) :
    review check_ccea61a72eec_1 e = .allSupported ↔ aligned check_ccea61a72eec_1 e :=
  allSupported_iff check_ccea61a72eec_1 e
example : tests check_ccea61a72eec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第一条（节选）　为了推进书香天津建设，提高全民阅读质量，丰富人民群众精神文化生活，增强思想道德素质和科学文化素质，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9bfd96fc31c7_1 : Rule :=
  ⟨"推进书香天津建设", "提高全民阅读质量", ["丰富人民群众精神文化生活", "增强思想道德素质和科学文化素质"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9bfd96fc31c7_1 (e : Evidence) :
    review check_9bfd96fc31c7_1 e = .allSupported ↔ aligned check_9bfd96fc31c7_1 e :=
  allSupported_iff check_9bfd96fc31c7_1 e
example : tests check_9bfd96fc31c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第一条（节选）　为了加强本市公共文化服务体系建设，加快公共文化服务发展，丰富人民群众精神文化生活，弘扬社会主义核心价值观，坚定文化自信，促进中国特色社会主义文化繁荣发展，提高全民文明素质，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_41fc1e2ce7db_1 : Rule :=
  ⟨"加强本市公共文化服务体系建设", "加快公共文化服务发展", ["丰富人民群众精神文化生活", "弘扬社会主义核心价值观", "坚定文化自信", "促进中国特色社会主义文化繁荣发展", "提高全民文明素质"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_41fc1e2ce7db_1 (e : Evidence) :
    review check_41fc1e2ce7db_1 e = .allSupported ↔ aligned check_41fc1e2ce7db_1 e :=
  allSupported_iff check_41fc1e2ce7db_1 e
example : tests check_41fc1e2ce7db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第一条（节选）　为了加强公共电信基础设施建设和保护，保障电信网络和信息的畅通与安全，更好地服务社会公众，根据《中华人民共和国电信条例》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ee90328799ee_1 : Rule :=
  ⟨"加强公共电信基础设施建设和保护", "保障电信网络和信息的畅通与安全", ["更好地服务社会公众"], (some "根据《中华人民共和国电信条例》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_ee90328799ee_1 (e : Evidence) :
    review check_ee90328799ee_1 e = .allSupported ↔ aligned check_ee90328799ee_1 e :=
  allSupported_iff check_ee90328799ee_1 e
example : tests check_ee90328799ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第一条（节选）　为了促进公园事业的发展，建设生态宜居城市，提高人民群众生活质量，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_f36e820925ef_1 : Rule :=
  ⟨"促进公园事业的发展", "建设生态宜居城市", ["提高人民群众生活质量"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_f36e820925ef_1 (e : Evidence) :
    review check_f36e820925ef_1 e = .allSupported ↔ aligned check_f36e820925ef_1 e :=
  allSupported_iff check_f36e820925ef_1 e
example : tests check_f36e820925ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第一条（节选）　为了加强公路管理，保障公路完好畅通，促进公路事业发展，发挥公路在经济社会发展中的作用，根据《中华人民共和国公路法》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_14204e7dde11_1 : Rule :=
  ⟨"加强公路管理", "保障公路完好畅通", ["促进公路事业发展", "发挥公路在经济社会发展中的作用"], (some "根据《中华人民共和国公路法》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_14204e7dde11_1 (e : Evidence) :
    review check_14204e7dde11_1 e = .allSupported ↔ aligned check_14204e7dde11_1 e :=
  allSupported_iff check_14204e7dde11_1 e
example : tests check_14204e7dde11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第一条（节选）　为加强养犬管理，保障公民健康和人身安全，维护公共秩序和市容环境，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_47538edad17c_1 : Rule :=
  ⟨"加强养犬管理", "保障公民健康和人身安全", ["维护公共秩序和市容环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_47538edad17c_1 (e : Evidence) :
    review check_47538edad17c_1 e = .allSupported ↔ aligned check_47538edad17c_1 e :=
  allSupported_iff check_47538edad17c_1 e
example : tests check_47538edad17c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第一条（节选）　为了促进养老服务健康发展，更好满足老年人养老服务需求，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1f051990a50_1 : Rule :=
  ⟨"促进养老服务健康发展", "更好满足老年人养老服务需求", [], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c1f051990a50_1 (e : Evidence) :
    review check_c1f051990a50_1 e = .allSupported ↔ aligned check_c1f051990a50_1 e :=
  allSupported_iff check_c1f051990a50_1 e
example : tests check_c1f051990a50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，推进农业机械化和农业机械装备产业转型升级，保障农业机械安全生产，建设现代都市型农业，根据《中华人民共和国农业机械化促进法》《农业机械安全监督管理条例》等有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_140d55b85f46_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "推进农业机械化和农业机械装备产业转型升级", ["保障农业机械安全生产", "建设现代都市型农业"], (some "根据《中华人民共和国农业机械化促进法》《农业机械安全监督管理条例》等有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_140d55b85f46_1 (e : Evidence) :
    review check_140d55b85f46_1 e = .allSupported ↔ aligned check_140d55b85f46_1 e :=
  allSupported_iff check_140d55b85f46_1 e
example : tests check_140d55b85f46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第一条（节选）　为了加强农村集体资产管理，保护集体资产所有者的合法权益，促进农村集体经济发展，根据国家有关法律、法规规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3983896a840e_1 : Rule :=
  ⟨"加强农村集体资产管理", "保护集体资产所有者的合法权益", ["促进农村集体经济发展"], (some "根据国家有关法律、法规规定"), (some "结合本市实际情况")⟩
theorem rule_3983896a840e_1 (e : Evidence) :
    review check_3983896a840e_1 e = .allSupported ↔ aligned check_3983896a840e_1 e :=
  allSupported_iff check_3983896a840e_1 e
example : tests check_3983896a840e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第一条（节选）　为了促进农民专业合作社的发展，提高农民生产经营组织化水平，保护农民专业合作社及其成员的合法权益，根据《中华人民共和国农民专业合作社法》和相关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0155772349b_1 : Rule :=
  ⟨"促进农民专业合作社的发展", "提高农民生产经营组织化水平", ["保护农民专业合作社及其成员的合法权益"], (some "根据《中华人民共和国农民专业合作社法》和相关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d0155772349b_1 (e : Evidence) :
    review check_d0155772349b_1 e = .allSupported ↔ aligned check_d0155772349b_1 e :=
  allSupported_iff check_d0155772349b_1 e
example : tests check_d0155772349b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第一条（节选）　为了促进和规范农民教育培训工作，提高农民科学文化素质和从业能力，依据《中华人民共和国农业法》、《中华人民共和国农业技术推广法》等相关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4cf63227d35b_1 : Rule :=
  ⟨"促进和规范农民教育培训工作", "提高农民科学文化素质和从业能力", [], (some "依据《中华人民共和国农业法》、《中华人民共和国农业技术推广法》等相关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_4cf63227d35b_1 (e : Evidence) :
    review check_4cf63227d35b_1 e = .allSupported ↔ aligned check_4cf63227d35b_1 e :=
  allSupported_iff check_4cf63227d35b_1 e
example : tests check_4cf63227d35b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第一条（节选）　为了发扬立法民主，规范立法听证活动，根据《中华人民共和国立法法》和《天津市地方性法规制定条例》的有关规定，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_e57897d929e7_1 : Rule :=
  ⟨"发扬立法民主", "规范立法听证活动", [], (some "根据《中华人民共和国立法法》和《天津市地方性法规制定条例》的有关规定"), (some "结合本市实际情况")⟩
theorem rule_e57897d929e7_1 (e : Evidence) :
    review check_e57897d929e7_1 e = .allSupported ↔ aligned check_e57897d929e7_1 e :=
  allSupported_iff check_e57897d929e7_1 e
example : tests check_e57897d929e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第一条（节选）　为了保护华侨的合法权益，充分发挥华侨在本市经济社会发展中的作用，根据宪法和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_afcb3a1cbe7d_1 : Rule :=
  ⟨"保护华侨的合法权益", "充分发挥华侨在本市经济社会发展中的作用", [], (some "根据宪法和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_afcb3a1cbe7d_1 (e : Evidence) :
    review check_afcb3a1cbe7d_1 e = .allSupported ↔ aligned check_afcb3a1cbe7d_1 e :=
  allSupported_iff check_afcb3a1cbe7d_1 e
example : tests check_afcb3a1cbe7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第一条（节选）　为了加强对本市历史风貌建筑的保护，规范历史风貌建筑管理，促进城市建设与社会文化的协调发展，根据国家有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_69180cb24895_1 : Rule :=
  ⟨"加强对本市历史风貌建筑的保护", "规范历史风貌建筑管理", ["促进城市建设与社会文化的协调发展"], (some "根据国家有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_69180cb24895_1 (e : Evidence) :
    review check_69180cb24895_1 e = .allSupported ↔ aligned check_69180cb24895_1 e :=
  allSupported_iff check_69180cb24895_1 e
example : tests check_69180cb24895_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第一条（节选）　为了规范司法鉴定活动，促进司法公正，维护当事人合法权益，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ee98dc9bc782_1 : Rule :=
  ⟨"规范司法鉴定活动", "促进司法公正", ["维护当事人合法权益"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_ee98dc9bc782_1 (e : Evidence) :
    review check_ee98dc9bc782_1 e = .allSupported ↔ aligned check_ee98dc9bc782_1 e :=
  allSupported_iff check_ee98dc9bc782_1 e
example : tests check_ee98dc9bc782_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第一条（节选）　为了规范本市商品房市场秩序，维护商品房交易当事人的合法权益，保证商品房的质量，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》和有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_9e9379235293_1 : Rule :=
  ⟨"规范本市商品房市场秩序", "维护商品房交易当事人的合法权益", ["保证商品房的质量", "促进房地产业的健康发展"], (some "根据《中华人民共和国城市房地产管理法》和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_9e9379235293_1 (e : Evidence) :
    review check_9e9379235293_1 e = .allSupported ↔ aligned check_9e9379235293_1 e :=
  allSupported_iff check_9e9379235293_1 e
example : tests check_9e9379235293_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第一条（节选）　为保障和促进本市图书、报刊出版事业的繁荣和发展，维护出版活动的正常秩序，保护经营者的合法权益，根据国务院《出版管理条例》和《印刷业管理条例》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_b45572ad6059_1 : Rule :=
  ⟨"保障和促进本市图书、报刊出版事业的繁荣和发展", "维护出版活动的正常秩序", ["保护经营者的合法权益"], (some "根据国务院《出版管理条例》和《印刷业管理条例》"), (some "结合本市实际情况")⟩
theorem rule_b45572ad6059_1 (e : Evidence) :
    review check_b45572ad6059_1 e = .allSupported ↔ aligned check_b45572ad6059_1 e :=
  allSupported_iff check_b45572ad6059_1 e
example : tests check_b45572ad6059_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第一条（节选）　为了加强土地管理，维护土地的社会主义公有制，保护、开发土地资源，合理利用土地，切实保护耕地，保障土地所有人和使用人的合法权益，促进社会经济的可持续发展，根据《中华人民共和国土地管理法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4b35057b5bb_1 : Rule :=
  ⟨"加强土地管理", "维护土地的社会主义公有制", ["保护、开发土地资源", "合理利用土地", "切实保护耕地", "保障土地所有人和使用人的合法权益", "促进社会经济的可持续发展"], (some "根据《中华人民共和国土地管理法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a4b35057b5bb_1 (e : Evidence) :
    review check_a4b35057b5bb_1 e = .allSupported ↔ aligned check_a4b35057b5bb_1 e :=
  allSupported_iff check_a4b35057b5bb_1 e
example : tests check_a4b35057b5bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国土壤污染防治法》等有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3edf90c2581f_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国土壤污染防治法》等有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_3edf90c2581f_1 (e : Evidence) :
    review check_3edf90c2581f_1 e = .allSupported ↔ aligned check_3edf90c2581f_1 e :=
  allSupported_iff check_3edf90c2581f_1 e
example : tests check_3edf90c2581f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第一条（节选）　为了加强地下空间规划管理，合理开发利用本市地下空间资源，促进经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_d03b7849f840_1 : Rule :=
  ⟨"加强地下空间规划管理", "合理开发利用本市地下空间资源", ["促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等有关法律、法规"), none⟩
theorem rule_d03b7849f840_1 (e : Evidence) :
    review check_d03b7849f840_1 e = .allSupported ↔ aligned check_d03b7849f840_1 e :=
  allSupported_iff check_d03b7849f840_1 e
example : tests check_d03b7849f840_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第一条（节选）　为了加强地名管理，推进地名标准化，适应经济社会发展以及国内国际交往的需要，方便人民群众生产生活，根据国务院《地名管理条例》和其他法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_1deeda4d6617_1 : Rule :=
  ⟨"加强地名管理", "推进地名标准化", ["适应经济社会发展以及国内国际交往的需要", "方便人民群众生产生活"], (some "根据国务院《地名管理条例》和其他法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_1deeda4d6617_1 (e : Evidence) :
    review check_1deeda4d6617_1 e = .allSupported ↔ aligned check_1deeda4d6617_1 e :=
  allSupported_iff check_1deeda4d6617_1 e
example : tests check_1deeda4d6617_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第一条（节选）　为了规范地方性法规的制定活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》的有关规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2f5eb3d9452c_1 : Rule :=
  ⟨"规范地方性法规的制定活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》的有关规定"), (some "结合本市实际情况")⟩
theorem rule_2f5eb3d9452c_1 (e : Evidence) :
    review check_2f5eb3d9452c_1 e = .allSupported ↔ aligned check_2f5eb3d9452c_1 e :=
  allSupported_iff check_2f5eb3d9452c_1 e
example : tests check_2f5eb3d9452c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第一条（节选）　为了加强地方金融监督管理，防范和化解金融风险，促进金融健康发展，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c6df7d35eabf_1 : Rule :=
  ⟨"加强地方金融监督管理", "防范和化解金融风险", ["促进金融健康发展"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_c6df7d35eabf_1 (e : Evidence) :
    review check_c6df7d35eabf_1 e = .allSupported ↔ aligned check_c6df7d35eabf_1 e :=
  allSupported_iff check_c6df7d35eabf_1 e
example : tests check_c6df7d35eabf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c2f1437f4504_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_c2f1437f4504_1 (e : Evidence) :
    review check_c2f1437f4504_1 e = .allSupported ↔ aligned check_c2f1437f4504_1 e :=
  allSupported_iff check_c2f1437f4504_1 e
example : tests check_c2f1437f4504_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第一条（节选）　为了规范城市供水用水活动，促进水资源节约利用，保障城市供水用水安全，维护城市供水企业和用水单位、个人的合法权益，根据国家有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_bbd99c4fbf77_1 : Rule :=
  ⟨"规范城市供水用水活动", "促进水资源节约利用", ["保障城市供水用水安全", "维护城市供水企业和用水单位、个人的合法权益"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_bbd99c4fbf77_1 (e : Evidence) :
    review check_bbd99c4fbf77_1 e = .allSupported ↔ aligned check_bbd99c4fbf77_1 e :=
  allSupported_iff check_bbd99c4fbf77_1 e
example : tests check_bbd99c4fbf77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第一条（节选）　为了加强本市城市道路规划建设、养护维修和路政管理，充分发挥城市道路功能，促进城市经济和社会发展，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8bb03f697d33_1 : Rule :=
  ⟨"加强本市城市道路规划建设、养护维修和路政管理", "充分发挥城市道路功能", ["促进城市经济和社会发展"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_8bb03f697d33_1 (e : Evidence) :
    review check_8bb03f697d33_1 e = .allSupported ↔ aligned check_8bb03f697d33_1 e :=
  allSupported_iff check_8bb03f697d33_1 e
example : tests check_8bb03f697d33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第一条（节选）　为了加强对城镇排水和再生水利用的管理，促进城镇污水处理和再生水利用，提高水资源利用率，改善水环境质量，防治城镇内涝灾害，保障公民生命、财产安全和公共安全，根据《中华人民共和国水法》、《城镇排水与污水处理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4973dc53ebc4_1 : Rule :=
  ⟨"加强对城镇排水和再生水利用的管理", "促进城镇污水处理和再生水利用", ["提高水资源利用率", "改善水环境质量", "防治城镇内涝灾害", "保障公民生命、财产安全和公共安全"], (some "根据《中华人民共和国水法》、《城镇排水与污水处理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4973dc53ebc4_1 (e : Evidence) :
    review check_4973dc53ebc4_1 e = .allSupported ↔ aligned check_4973dc53ebc4_1 e :=
  allSupported_iff check_4973dc53ebc4_1 e
example : tests check_4973dc53ebc4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第一条（节选）　为了加强对本市基本农田的保护和管理，促进农业生产和国民经济的可持续发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、《基本农田保护条例》和有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_b05ff8383ac8_1 : Rule :=
  ⟨"加强对本市基本农田的保护和管理", "促进农业生产和国民经济的可持续发展", [], (some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、《基本农田保护条例》和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_b05ff8383ac8_1 (e : Evidence) :
    review check_b05ff8383ac8_1 e = .allSupported ↔ aligned check_b05ff8383ac8_1 e :=
  allSupported_iff check_b05ff8383ac8_1 e
example : tests check_b05ff8383ac8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第一条（节选）　为了防治大气污染，保护和改善生活环境和生态环境，保障公众健康，促进经济和社会的可持续发展，根据《中华人民共和国大气污染防治法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_9a0d228dba15_1 : Rule :=
  ⟨"防治大气污染", "保护和改善生活环境和生态环境", ["保障公众健康", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国大气污染防治法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_9a0d228dba15_1 (e : Evidence) :
    review check_9a0d228dba15_1 e = .allSupported ↔ aligned check_9a0d228dba15_1 e :=
  allSupported_iff check_9a0d228dba15_1 e
example : tests check_9a0d228dba15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第一条（节选）　为了保护好、传承好、利用好大运河文化遗产，弘扬中华优秀传统文化，坚定文化自信，推动以文化人、以文惠民、以文润城、以文兴业，促进经济社会高质量发展，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3456a7933764_1 : Rule :=
  ⟨"保护好、传承好、利用好大运河文化遗产", "弘扬中华优秀传统文化", ["坚定文化自信", "推动以文化人、以文惠民、以文润城、以文兴业", "促进经济社会高质量发展"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3456a7933764_1 (e : Evidence) :
    review check_3456a7933764_1 e = .allSupported ↔ aligned check_3456a7933764_1 e :=
  allSupported_iff check_3456a7933764_1 e
example : tests check_3456a7933764_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第一条（节选）　为了保障失业人员在失业期间的基本生活，促进其再就业，根据《中华人民共和国社会保险法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e62550966361_1 : Rule :=
  ⟨"保障失业人员在失业期间的基本生活", "促进其再就业", [], (some "根据《中华人民共和国社会保险法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_e62550966361_1 (e : Evidence) :
    review check_e62550966361_1 e = .allSupported ↔ aligned check_e62550966361_1 e :=
  allSupported_iff check_e62550966361_1 e
example : tests check_e62550966361_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a245b9d067f2_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a245b9d067f2_1 (e : Evidence) :
    review check_a245b9d067f2_1 e = .allSupported ↔ aligned check_a245b9d067f2_1 e :=
  allSupported_iff check_a245b9d067f2_1 e
example : tests check_a245b9d067f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第一条（节选）　为了促进学前教育事业健康发展，规范学前教育工作，维护学龄前儿童、保育教育人员和幼儿园的合法权益，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_14e681cbdce0_1 : Rule :=
  ⟨"促进学前教育事业健康发展", "规范学前教育工作", ["维护学龄前儿童、保育教育人员和幼儿园的合法权益"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_14e681cbdce0_1 (e : Evidence) :
    review check_14e681cbdce0_1 e = .allSupported ↔ aligned check_14e681cbdce0_1 e :=
  allSupported_iff check_14e681cbdce0_1 e
example : tests check_14e681cbdce0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第一条（节选）　为了加强学校安全管理，维护学校正常的教育教学秩序，保障学生、教职工的合法权益，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3812ede41d41_1 : Rule :=
  ⟨"加强学校安全管理", "维护学校正常的教育教学秩序", ["保障学生、教职工的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_3812ede41d41_1 (e : Evidence) :
    review check_3812ede41d41_1 e = .allSupported ↔ aligned check_3812ede41d41_1 e :=
  allSupported_iff check_3812ede41d41_1 e
example : tests check_3812ede41d41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7628bfb9f148_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_7628bfb9f148_1 (e : Evidence) :
    review check_7628bfb9f148_1 e = .allSupported ↔ aligned check_7628bfb9f148_1 e :=
  allSupported_iff check_7628bfb9f148_1 e
example : tests check_7628bfb9f148_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和《宗教事务条例》等行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8b3b780d39d7_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和《宗教事务条例》等行政法规"), (some "结合本市实际情况")⟩
theorem rule_8b3b780d39d7_1 (e : Evidence) :
    review check_8b3b780d39d7_1 e = .allSupported ↔ aligned check_8b3b780d39d7_1 e :=
  allSupported_iff check_8b3b780d39d7_1 e
example : tests check_8b3b780d39d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第一条（节选）　为了保障适龄儿童、少年享有平等接受义务教育的权利，促进义务教育均衡发展，保证义务教育的实施，根据《中华人民共和国义务教育法》等有关法律、法规的规定，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_a5d0d9d206bc_1 : Rule :=
  ⟨"保障适龄儿童、少年享有平等接受义务教育的权利", "促进义务教育均衡发展", ["保证义务教育的实施"], (some "根据《中华人民共和国义务教育法》等有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_a5d0d9d206bc_1 (e : Evidence) :
    review check_a5d0d9d206bc_1 e = .allSupported ↔ aligned check_a5d0d9d206bc_1 e :=
  allSupported_iff check_a5d0d9d206bc_1 e
example : tests check_a5d0d9d206bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第一条（节选）　为了加强农业技术推广工作，促使农业科研成果和实用技术尽快应用于农业生产，增强科技支撑保障能力，促进本市农业和农村经济可持续发展，根据《中华人民共和国农业技术推广法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_dbe5e9489fa4_1 : Rule :=
  ⟨"加强农业技术推广工作", "促使农业科研成果和实用技术尽快应用于农业生产", ["增强科技支撑保障能力", "促进本市农业和农村经济可持续发展"], (some "根据《中华人民共和国农业技术推广法》"), (some "结合本市实际情况")⟩
theorem rule_dbe5e9489fa4_1 (e : Evidence) :
    review check_dbe5e9489fa4_1 e = .allSupported ↔ aligned check_dbe5e9489fa4_1 e :=
  allSupported_iff check_dbe5e9489fa4_1 e
example : tests check_dbe5e9489fa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第一条（节选）　为鼓励台湾同胞在本市投资，保障台湾同胞投资者的合法权益，促进本市与台湾两地的经济发展，根据《中华人民共和国台湾同胞投资保护法》和有关法律、法规，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_4b8fd15e81d3_1 : Rule :=
  ⟨"鼓励台湾同胞在本市投资", "保障台湾同胞投资者的合法权益", ["促进本市与台湾两地的经济发展"], (some "根据《中华人民共和国台湾同胞投资保护法》和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_4b8fd15e81d3_1 (e : Evidence) :
    review check_4b8fd15e81d3_1 e = .allSupported ↔ aligned check_4b8fd15e81d3_1 e :=
  allSupported_iff check_4b8fd15e81d3_1 e
example : tests check_4b8fd15e81d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第一条（节选）　为保护、培育和合理利用森林资源，加快林业发展，改善生态环境，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和其他有关法律、法规的规定，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_2e2c415bb730_1 : Rule :=
  ⟨"保护、培育和合理利用森林资源", "加快林业发展", ["改善生态环境"], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和其他有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_2e2c415bb730_1 (e : Evidence) :
    review check_2e2c415bb730_1 e = .allSupported ↔ aligned check_2e2c415bb730_1 e :=
  allSupported_iff check_2e2c415bb730_1 e
example : tests check_2e2c415bb730_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第一条（节选）　为实施《中华人民共和国母婴保健法》，保障母亲和婴儿健康，提高出生人口素质，结合本市实际情况，制定本办法。
并列立法目的及地方背景
-/
def check_2f6c88a4c174_1 : Rule :=
  ⟨"实施《中华人民共和国母婴保健法》", "保障母亲和婴儿健康", ["提高出生人口素质"], none, (some "结合本市实际情况")⟩
theorem rule_2f6c88a4c174_1 (e : Evidence) :
    review check_2f6c88a4c174_1 e = .allSupported ↔ aligned check_2f6c88a4c174_1 e :=
  allSupported_iff check_2f6c88a4c174_1 e
example : tests check_2f6c88a4c174_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第一条（节选）　为合理开发、利用、节约和保护水资源，防治水害，发挥水资源综合效益，实现水资源的可持续利用，促进国民经济和社会发展，依据《中华人民共和国水法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_47bcc89184c6_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "防治水害", ["发挥水资源综合效益", "实现水资源的可持续利用", "促进国民经济和社会发展"], (some "依据《中华人民共和国水法》"), (some "结合本市实际情况")⟩
theorem rule_47bcc89184c6_1 (e : Evidence) :
    review check_47bcc89184c6_1 e = .allSupported ↔ aligned check_47bcc89184c6_1 e :=
  allSupported_iff check_47bcc89184c6_1 e
example : tests check_47bcc89184c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第一条（节选）　为了促进本市客运公共交通健康发展，维护客运公共交通市场秩序，保护乘客和经营者的合法权益，满足公众基本出行需要，保障公共交通安全，根据国家法律法规相关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c2db3962bd1_1 : Rule :=
  ⟨"促进本市客运公共交通健康发展", "维护客运公共交通市场秩序", ["保护乘客和经营者的合法权益", "满足公众基本出行需要", "保障公共交通安全"], (some "根据国家法律法规相关规定"), (some "结合本市实际")⟩
theorem rule_1c2db3962bd1_1 (e : Evidence) :
    review check_1c2db3962bd1_1 e = .allSupported ↔ aligned check_1c2db3962bd1_1 e :=
  allSupported_iff check_1c2db3962bd1_1 e
example : tests check_1c2db3962bd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第一条（节选）　为了加强客运出租汽车行业的管理，提高客运出租汽车服务质量，维护客运出租汽车运营市场秩序，保障乘客和客运出租汽车经营企业、个体工商户及其从业人员的合法权益，根据国家有关规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_1dfc1a041c05_1 : Rule :=
  ⟨"加强客运出租汽车行业的管理", "提高客运出租汽车服务质量", ["维护客运出租汽车运营市场秩序", "保障乘客和客运出租汽车经营企业、个体工商户及其从业人员的合法权益"], (some "根据国家有关规定"), (some "结合本市实际情况")⟩
theorem rule_1dfc1a041c05_1 (e : Evidence) :
    review check_1dfc1a041c05_1 e = .allSupported ↔ aligned check_1dfc1a041c05_1 e :=
  allSupported_iff check_1dfc1a041c05_1 e
example : tests check_1dfc1a041c05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第一条（节选）　为了保障少数民族的合法权益，维护和发展平等、团结、互助、和谐的民族关系，促进各民族共同繁荣，根据有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_ff8bfe264e50_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展平等、团结、互助、和谐的民族关系", ["促进各民族共同繁荣"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_ff8bfe264e50_1 (e : Evidence) :
    review check_ff8bfe264e50_1 e = .allSupported ↔ aligned check_ff8bfe264e50_1 e :=
  allSupported_iff check_ff8bfe264e50_1 e
example : tests check_ff8bfe264e50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_afe5a4bb5fd6_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_afe5a4bb5fd6_1 (e : Evidence) :
    review check_afe5a4bb5fd6_1 e = .allSupported ↔ aligned check_afe5a4bb5fd6_1 e :=
  allSupported_iff check_afe5a4bb5fd6_1 e
example : tests check_afe5a4bb5fd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护劳动者合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6583d99f1c45_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督", "维护劳动者合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6583d99f1c45_1 (e : Evidence) :
    review check_6583d99f1c45_1 e = .allSupported ↔ aligned check_6583d99f1c45_1 e :=
  allSupported_iff check_6583d99f1c45_1 e
example : tests check_6583d99f1c45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第一条（节选）　为了加强市容和环境卫生管理，营造整洁美观、现代大气、文明有序、开放包容、安全高效的城市环境，推进创新、宜居、美丽、韧性、文明、智慧的现代化人民城市建设，根据有关法律、行政法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d33e5e249ba3_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "营造整洁美观、现代大气、文明有序、开放包容、安全高效的城市环境", ["推进创新、宜居、美丽、韧性、文明、智慧的现代化人民城市建设"], (some "根据有关法律、行政法规规定"), (some "结合本市实际")⟩
theorem rule_d33e5e249ba3_1 (e : Evidence) :
    review check_d33e5e249ba3_1 e = .allSupported ↔ aligned check_d33e5e249ba3_1 e :=
  allSupported_iff check_d33e5e249ba3_1 e
example : tests check_d33e5e249ba3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第一条（节选）　为了建设更高水平的平安天津，提高社会治理现代化水平，维护社会长治久安，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28bde0b0a6f8_1 : Rule :=
  ⟨"建设更高水平的平安天津", "提高社会治理现代化水平", ["维护社会长治久安"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_28bde0b0a6f8_1 (e : Evidence) :
    review check_28bde0b0a6f8_1 e = .allSupported ↔ aligned check_28bde0b0a6f8_1 e :=
  allSupported_iff check_28bde0b0a6f8_1 e
example : tests check_28bde0b0a6f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第一条（节选）　为了加强和规范建筑市场管理，保护建筑活动当事人的合法权益，维护建筑市场秩序，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_11269947277d_1 : Rule :=
  ⟨"加强和规范建筑市场管理", "保护建筑活动当事人的合法权益", ["维护建筑市场秩序"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_11269947277d_1 (e : Evidence) :
    review check_11269947277d_1 e = .allSupported ↔ aligned check_11269947277d_1 e :=
  allSupported_iff check_11269947277d_1 e
example : tests check_11269947277d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第一条（节选）　为了加强本市建设工程施工安全管理，保障人民群众生命和财产安全，根据《中华人民共和国安全生产法》、国务院《建设工程安全生产管理条例》等有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a0e88c5e36be_1 : Rule :=
  ⟨"加强本市建设工程施工安全管理", "保障人民群众生命和财产安全", [], (some "根据《中华人民共和国安全生产法》、国务院《建设工程安全生产管理条例》等有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_a0e88c5e36be_1 (e : Evidence) :
    review check_a0e88c5e36be_1 e = .allSupported ↔ aligned check_a0e88c5e36be_1 e :=
  allSupported_iff check_a0e88c5e36be_1 e
example : tests check_a0e88c5e36be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第一条（节选）　为了加强建设工程质量管理，保证建设工程质量，保护人民生命和财产安全，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_300eb0c46c61_1 : Rule :=
  ⟨"加强建设工程质量管理", "保证建设工程质量", ["保护人民生命和财产安全"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_300eb0c46c61_1 (e : Evidence) :
    review check_300eb0c46c61_1 e = .allSupported ↔ aligned check_300eb0c46c61_1 e :=
  allSupported_iff check_300eb0c46c61_1 e
example : tests check_300eb0c46c61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律和国务院《志愿服务条例》等行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_b53dc4842997_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据有关法律和国务院《志愿服务条例》等行政法规"), (some "结合本市实际情况")⟩
theorem rule_b53dc4842997_1 (e : Evidence) :
    review check_b53dc4842997_1 e = .allSupported ↔ aligned check_b53dc4842997_1 e :=
  allSupported_iff check_b53dc4842997_1 e
example : tests check_b53dc4842997_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第一条（节选）　为了加强房屋安全使用管理，维护社会公共利益，保障公民、法人和其他组织的生命财产安全，根据国家法律、法规的有关规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e762b438bbcc_1 : Rule :=
  ⟨"加强房屋安全使用管理", "维护社会公共利益", ["保障公民、法人和其他组织的生命财产安全"], (some "根据国家法律、法规的有关规定"), (some "结合本市实际情况")⟩
theorem rule_e762b438bbcc_1 (e : Evidence) :
    review check_e762b438bbcc_1 e = .allSupported ↔ aligned check_e762b438bbcc_1 e :=
  allSupported_iff check_e762b438bbcc_1 e
example : tests check_e762b438bbcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，提高经济效益，保证项目质量，根据《中华人民共和国招标投标法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_ace1addfd1ec_1 : Rule :=
  ⟨"规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", ["提高经济效益", "保证项目质量"], (some "根据《中华人民共和国招标投标法》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_ace1addfd1ec_1 (e : Evidence) :
    review check_ace1addfd1ec_1 e = .allSupported ↔ aligned check_ace1addfd1ec_1 e :=
  allSupported_iff check_ace1addfd1ec_1 e
example : tests check_ace1addfd1ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第一条（节选）　为了控制吸烟，减少烟草烟雾危害，保障公众健康，提高城市文明水平，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_50f9571e3ab5_1 : Rule :=
  ⟨"控制吸烟", "减少烟草烟雾危害", ["保障公众健康", "提高城市文明水平"], (some "根据有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_50f9571e3ab5_1 (e : Evidence) :
    review check_50f9571e3ab5_1 e = .allSupported ↔ aligned check_50f9571e3ab5_1 e :=
  allSupported_iff check_50f9571e3ab5_1 e
example : tests check_50f9571e3ab5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第一条（节选）　为了建立健全京津冀社会保障卡一卡通服务管理体系，提升公共服务便民化水平，推进京津冀公共服务共建共享，推动京津冀协同发展走深走实，根据国家有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_40bc20663135_1 : Rule :=
  ⟨"建立健全京津冀社会保障卡一卡通服务管理体系", "提升公共服务便民化水平", ["推进京津冀公共服务共建共享", "推动京津冀协同发展走深走实"], (some "根据国家有关规定"), (some "结合本市实际")⟩
theorem rule_40bc20663135_1 (e : Evidence) :
    review check_40bc20663135_1 e = .allSupported ↔ aligned check_40bc20663135_1 e :=
  allSupported_iff check_40bc20663135_1 e
example : tests check_40bc20663135_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第一条（节选）　为了规范政府投资管理，提高政府投资效益，激发社会投资活力，根据国务院《政府投资条例》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1a2fea0e82d_1 : Rule :=
  ⟨"规范政府投资管理", "提高政府投资效益", ["激发社会投资活力"], (some "根据国务院《政府投资条例》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b1a2fea0e82d_1 (e : Evidence) :
    review check_b1a2fea0e82d_1 e = .allSupported ↔ aligned check_b1a2fea0e82d_1 e :=
  allSupported_iff check_b1a2fea0e82d_1 e
example : tests check_b1a2fea0e82d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第一条（节选）　为了完善教育督导制度，保障教育法律、法规、规章和国家教育方针、政策的贯彻执行，实施素质教育，提高教育质量，促进教育公平，推动教育事业科学发展，根据《中华人民共和国教育法》、《教育督导条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3335d2aa1361_1 : Rule :=
  ⟨"完善教育督导制度", "保障教育法律、法规、规章和国家教育方针、政策的贯彻执行", ["实施素质教育", "提高教育质量", "促进教育公平", "推动教育事业科学发展"], (some "根据《中华人民共和国教育法》、《教育督导条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3335d2aa1361_1 (e : Evidence) :
    review check_3335d2aa1361_1 e = .allSupported ↔ aligned check_3335d2aa1361_1 e :=
  allSupported_iff check_3335d2aa1361_1 e
example : tests check_3335d2aa1361_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第一条（节选）　为了保护和合理利用旅游资源，促进旅游业高质量发展，满足人民群众多样化多层次的旅游需求，根据《中华人民共和国旅游法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5945dc7423fb_1 : Rule :=
  ⟨"保护和合理利用旅游资源", "促进旅游业高质量发展", ["满足人民群众多样化多层次的旅游需求"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5945dc7423fb_1 (e : Evidence) :
    review check_5945dc7423fb_1 e = .allSupported ↔ aligned check_5945dc7423fb_1 e :=
  allSupported_iff check_5945dc7423fb_1 e
example : tests check_5945dc7423fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效利用无线电频谱资源，保证无线电业务的正常进行，促进经济社会高质量发展，根据《中华人民共和国无线电管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9f4e770646b_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效利用无线电频谱资源", "保证无线电业务的正常进行", "促进经济社会高质量发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a9f4e770646b_1 (e : Evidence) :
    review check_a9f4e770646b_1 e = .allSupported ↔ aligned check_a9f4e770646b_1 e :=
  allSupported_iff check_a9f4e770646b_1 e
example : tests check_a9f4e770646b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f951d25b636_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2f951d25b636_1 (e : Evidence) :
    review check_2f951d25b636_1 e = .allSupported ↔ aligned check_2f951d25b636_1 e :=
  allSupported_iff check_2f951d25b636_1 e
example : tests check_2f951d25b636_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第一条（节选）　为了保障村民委员会实行民主选举和村民依法行使民主权利，促进农村基层群众性自治组织建设，根据《中华人民共和国村民委员会组织法》，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_86e101a0c174_1 : Rule :=
  ⟨"保障村民委员会实行民主选举和村民依法行使民主权利", "促进农村基层群众性自治组织建设", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本市实际情况")⟩
theorem rule_86e101a0c174_1 (e : Evidence) :
    review check_86e101a0c174_1 e = .allSupported ↔ aligned check_86e101a0c174_1 e :=
  allSupported_iff check_86e101a0c174_1 e
example : tests check_86e101a0c174_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第一条（节选）　为了加强标准化工作，促进质量提升和科学技术进步，推动经济社会高质量发展，根据《中华人民共和国标准化法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59b6e4cc1dc8_1 : Rule :=
  ⟨"加强标准化工作", "促进质量提升和科学技术进步", ["推动经济社会高质量发展"], (some "根据《中华人民共和国标准化法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_59b6e4cc1dc8_1 (e : Evidence) :
    review check_59b6e4cc1dc8_1 e = .allSupported ↔ aligned check_59b6e4cc1dc8_1 e :=
  allSupported_iff check_59b6e4cc1dc8_1 e
example : tests check_59b6e4cc1dc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进城市治理体系和治理能力现代化，服务全面建设社会主义现代化大都市，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a01d2347a516_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进城市治理体系和治理能力现代化", "服务全面建设社会主义现代化大都市"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a01d2347a516_1 (e : Evidence) :
    review check_a01d2347a516_1 e = .allSupported ↔ aligned check_a01d2347a516_1 e :=
  allSupported_iff check_a01d2347a516_1 e
example : tests check_a01d2347a516_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第一条（节选）　为加强殡葬管理，推进殡葬改革，促进本市社会主义精神文明建设，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_64835e543afa_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["促进本市社会主义精神文明建设"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_64835e543afa_1 (e : Evidence) :
    review check_64835e543afa_1 e = .allSupported ↔ aligned check_64835e543afa_1 e :=
  allSupported_iff check_64835e543afa_1 e
example : tests check_64835e543afa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第一条（节选）　为了促进民办教育事业的健康发展，维护民办学校及其举办者、教职工、受教育者的合法权益，根据《中华人民共和国民办教育促进法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_34d0618c519f_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", "维护民办学校及其举办者、教职工、受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_34d0618c519f_1 (e : Evidence) :
    review check_34d0618c519f_1 e = .allSupported ↔ aligned check_34d0618c519f_1 e :=
  allSupported_iff check_34d0618c519f_1 e
example : tests check_34d0618c519f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，激发民营经济组织活力和创造力，促进民营经济健康发展和民营经济人士健康成长，发挥民营经济在国民经济和社会发展中的重要作用，根据《中华人民共和国民营经济促进法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_faf73ea8e947_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["激发民营经济组织活力和创造力", "促进民营经济健康发展和民营经济人士健康成长", "发挥民营经济在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国民营经济促进法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_faf73ea8e947_1 (e : Evidence) :
    review check_faf73ea8e947_1 e = .allSupported ↔ aligned check_faf73ea8e947_1 e :=
  allSupported_iff check_faf73ea8e947_1 e
example : tests check_faf73ea8e947_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第一条（节选）　为了科学保护和合理开发利用气候资源，应对气候变化，推进碳达峰碳中和目标实现，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1d0296d60e2_1 : Rule :=
  ⟨"科学保护和合理开发利用气候资源", "应对气候变化", ["推进碳达峰碳中和目标实现", "促进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b1d0296d60e2_1 (e : Evidence) :
    review check_b1d0296d60e2_1 e = .allSupported ↔ aligned check_b1d0296d60e2_1 e :=
  allSupported_iff check_b1d0296d60e2_1 e
example : tests check_b1d0296d60e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第一条（节选）　为了防治水污染，保护和改善本市水环境质量，保障饮用水安全，促进经济社会全面协调可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》等有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6796228f520e_1 : Rule :=
  ⟨"防治水污染", "保护和改善本市水环境质量", ["保障饮用水安全", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》等有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_6796228f520e_1 (e : Evidence) :
    review check_6796228f520e_1 e = .allSupported ↔ aligned check_6796228f520e_1 e :=
  allSupported_iff check_6796228f520e_1 e
example : tests check_6796228f520e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第一条（节选）　为了保障永定河流域的防洪安全、水资源安全和生态安全，促进文化保护传承，实现人与自然和谐共生，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1565e1b7abde_1 : Rule :=
  ⟨"保障永定河流域的防洪安全、水资源安全和生态安全", "促进文化保护传承", ["实现人与自然和谐共生"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1565e1b7abde_1 (e : Evidence) :
    review check_1565e1b7abde_1 e = .allSupported ↔ aligned check_1565e1b7abde_1 e :=
  allSupported_iff check_1565e1b7abde_1 e
example : tests check_1565e1b7abde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第一条（节选）　为了加强河道管理，保障防洪、排涝和供水安全，改善城乡水环境和生态，发挥河道的综合效益，根据国家有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_f3f9cd133403_1 : Rule :=
  ⟨"加强河道管理", "保障防洪、排涝和供水安全", ["改善城乡水环境和生态", "发挥河道的综合效益"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_f3f9cd133403_1 (e : Evidence) :
    review check_f3f9cd133403_1 e = .allSupported ↔ aligned check_f3f9cd133403_1 e :=
  allSupported_iff check_f3f9cd133403_1 e
example : tests check_f3f9cd133403_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8a4910fa2c92_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_8a4910fa2c92_1 (e : Evidence) :
    review check_8a4910fa2c92_1 e = .allSupported ↔ aligned check_8a4910fa2c92_1 e :=
  allSupported_iff check_8a4910fa2c92_1 e
example : tests check_8a4910fa2c92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第一条（节选）　为了加强法治宣传教育，提升公民法治素养，提高社会治理法治化水平，推进法治天津建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aac27703cae1_1 : Rule :=
  ⟨"加强法治宣传教育", "提升公民法治素养", ["提高社会治理法治化水平", "推进法治天津建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_aac27703cae1_1 (e : Evidence) :
    review check_aac27703cae1_1 e = .allSupported ↔ aligned check_aac27703cae1_1 e :=
  allSupported_iff check_aac27703cae1_1 e
example : tests check_aac27703cae1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第一条（节选）　为了加强海域使用管理，维护国家海域所有权和海域使用权人的合法权益，保障海域的合理开发和可持续利用，促进天津滨海新区开发开放，根据《中华人民共和国海域使用管理法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8d1b01266d62_1 : Rule :=
  ⟨"加强海域使用管理", "维护国家海域所有权和海域使用权人的合法权益", ["保障海域的合理开发和可持续利用", "促进天津滨海新区开发开放"], (some "根据《中华人民共和国海域使用管理法》"), (some "结合本市实际情况")⟩
theorem rule_8d1b01266d62_1 (e : Evidence) :
    review check_8d1b01266d62_1 e = .allSupported ↔ aligned check_8d1b01266d62_1 e :=
  allSupported_iff check_8d1b01266d62_1 e
example : tests check_8d1b01266d62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第一条（节选）　为了保护消费者的合法权益，促进社会经济健康发展，根据《中华人民共和国消费者权益保护法》和有关法律、法规规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_25aa9dd86caf_1 : Rule :=
  ⟨"保护消费者的合法权益", "促进社会经济健康发展", [], (some "根据《中华人民共和国消费者权益保护法》和有关法律、法规规定"), (some "结合本市实际情况")⟩
theorem rule_25aa9dd86caf_1 (e : Evidence) :
    review check_25aa9dd86caf_1 e = .allSupported ↔ aligned check_25aa9dd86caf_1 e :=
  allSupported_iff check_25aa9dd86caf_1 e
example : tests check_25aa9dd86caf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc42897975d9_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_cc42897975d9_1 (e : Evidence) :
    review check_cc42897975d9_1 e = .allSupported ↔ aligned check_cc42897975d9_1 e :=
  allSupported_iff check_cc42897975d9_1 e
example : tests check_cc42897975d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第一条（节选）　为加强本市渔业资源的保护、增殖、开发和合理利用，维护渔业生产者的合法权益，保障渔业生产安全和水产品质量安全，促进渔业可持续发展，根据《中华人民共和国渔业法》等法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_d30e0f7c973c_1 : Rule :=
  ⟨"加强本市渔业资源的保护、增殖、开发和合理利用", "维护渔业生产者的合法权益", ["保障渔业生产安全和水产品质量安全", "促进渔业可持续发展"], (some "根据《中华人民共和国渔业法》等法律、法规"), (some "结合本市实际情况")⟩
theorem rule_d30e0f7c973c_1 (e : Evidence) :
    review check_d30e0f7c973c_1 e = .allSupported ↔ aligned check_d30e0f7c973c_1 e :=
  allSupported_iff check_d30e0f7c973c_1 e
example : tests check_d30e0f7c973c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df29656f29ec_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益", "促进燃气事业高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_df29656f29ec_1 (e : Evidence) :
    review check_df29656f29ec_1 e = .allSupported ↔ aligned check_df29656f29ec_1 e :=
  allSupported_iff check_df29656f29ec_1 e
example : tests check_df29656f29ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，根据《中华人民共和国民法典》和国务院《物业管理条例》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_d020bc3e5b24_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", [], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_d020bc3e5b24_1 (e : Evidence) :
    review check_d020bc3e5b24_1 e = .allSupported ↔ aligned check_d020bc3e5b24_1 e :=
  allSupported_iff check_d020bc3e5b24_1 e
example : tests check_d020bc3e5b24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第一条（节选）　为了加强特种设备安全工作，预防特种设备事故，保障人身和财产安全，促进经济社会可持续发展，根据《中华人民共和国特种设备安全法》等法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_d171608ee244_1 : Rule :=
  ⟨"加强特种设备安全工作", "预防特种设备事故", ["保障人身和财产安全", "促进经济社会可持续发展"], (some "根据《中华人民共和国特种设备安全法》等法律、法规"), (some "结合本市实际情况")⟩
theorem rule_d171608ee244_1 (e : Evidence) :
    review check_d171608ee244_1 e = .allSupported ↔ aligned check_d171608ee244_1 e :=
  allSupported_iff check_d171608ee244_1 e
example : tests check_d171608ee244_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第一条（节选）　为了加强生态文明教育，增强全社会生态文明意识，推动构建生态环境治理全民行动体系，推进生态文明建设，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23eba352c589_1 : Rule :=
  ⟨"加强生态文明教育", "增强全社会生态文明意识", ["推动构建生态环境治理全民行动体系", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_23eba352c589_1 (e : Evidence) :
    review check_23eba352c589_1 e = .allSupported ↔ aligned check_23eba352c589_1 e :=
  allSupported_iff check_23eba352c589_1 e
example : tests check_23eba352c589_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《全国人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决议》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_bff3b40f8659_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《全国人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决议》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_bff3b40f8659_1 (e : Evidence) :
    review check_bff3b40f8659_1 e = .allSupported ↔ aligned check_bff3b40f8659_1 e :=
  allSupported_iff check_bff3b40f8659_1 e
example : tests check_bff3b40f8659_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第一条（节选）　为了加强生活垃圾管理，改善人居环境，保障公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_97e8557f0368_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善人居环境", ["保障公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_97e8557f0368_1 (e : Evidence) :
    review check_97e8557f0368_1 e = .allSupported ↔ aligned check_97e8557f0368_1 e :=
  allSupported_iff check_97e8557f0368_1 e
example : tests check_97e8557f0368_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第一条（节选）　为了加强电力设施保护，保障电力建设的顺利进行，保障电力生产、运行安全，维护公共安全和公共利益，根据《中华人民共和国电力法》、《电力设施保护条例》等法律法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_42d4e63e4bc2_1 : Rule :=
  ⟨"加强电力设施保护", "保障电力建设的顺利进行", ["保障电力生产、运行安全", "维护公共安全和公共利益"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等法律法规"), (some "结合本市实际情况")⟩
theorem rule_42d4e63e4bc2_1 (e : Evidence) :
    review check_42d4e63e4bc2_1 e = .allSupported ↔ aligned check_42d4e63e4bc2_1 e :=
  allSupported_iff check_42d4e63e4bc2_1 e
example : tests check_42d4e63e4bc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第一条（节选）　为了促进和规范矛盾纠纷多元化解工作，保障当事人合法权益，维护社会和谐稳定，提高社会治理现代化水平，建设更高水平的平安天津，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2aa8d306f41a_1 : Rule :=
  ⟨"促进和规范矛盾纠纷多元化解工作", "保障当事人合法权益", ["维护社会和谐稳定", "提高社会治理现代化水平", "建设更高水平的平安天津"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2aa8d306f41a_1 (e : Evidence) :
    review check_2aa8d306f41a_1 e = .allSupported ↔ aligned check_2aa8d306f41a_1 e :=
  allSupported_iff check_2aa8d306f41a_1 e
example : tests check_2aa8d306f41a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第一条（节选）　为了加强知识产权保护，激发创新活力，营造尊重知识价值、公平竞争的营商环境，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_9845eba9a994_1 : Rule :=
  ⟨"加强知识产权保护", "激发创新活力", ["营造尊重知识价值、公平竞争的营商环境"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_9845eba9a994_1 (e : Evidence) :
    review check_9845eba9a994_1 e = .allSupported ↔ aligned check_9845eba9a994_1 e :=
  allSupported_iff check_9845eba9a994_1 e
example : tests check_9845eba9a994_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第一条（节选）　为了保护石油、天然气管道，保障石油、天然气输送安全，维护能源安全和公共安全，根据《中华人民共和国石油天然气管道保护法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_90dd59f693af_1 : Rule :=
  ⟨"保护石油、天然气管道", "保障石油、天然气输送安全", ["维护能源安全和公共安全"], (some "根据《中华人民共和国石油天然气管道保护法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_90dd59f693af_1 (e : Evidence) :
    review check_90dd59f693af_1 e = .allSupported ↔ aligned check_90dd59f693af_1 e :=
  allSupported_iff check_90dd59f693af_1 e
example : tests check_90dd59f693af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第一条（节选）　为了加强矿产资源管理，维护矿产资源的国家所有权，保护探矿权人和采矿权人的合法权益，促进矿业的可持续发展，根据《中华人民共和国矿产资源法》和有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_f9fb3963a707_1 : Rule :=
  ⟨"加强矿产资源管理", "维护矿产资源的国家所有权", ["保护探矿权人和采矿权人的合法权益", "促进矿业的可持续发展"], (some "根据《中华人民共和国矿产资源法》和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_f9fb3963a707_1 (e : Evidence) :
    review check_f9fb3963a707_1 e = .allSupported ↔ aligned check_f9fb3963a707_1 e :=
  allSupported_iff check_f9fb3963a707_1 e
example : tests check_f9fb3963a707_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第一条（节选）　为了促进实现碳达峰、碳中和目标，推动经济社会发展全面绿色转型，推进生态文明建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4127df071bb_1 : Rule :=
  ⟨"促进实现碳达峰、碳中和目标", "推动经济社会发展全面绿色转型", ["推进生态文明建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c4127df071bb_1 (e : Evidence) :
    review check_c4127df071bb_1 e = .allSupported ↔ aligned check_c4127df071bb_1 e :=
  allSupported_iff check_c4127df071bb_1 e
example : tests check_c4127df071bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第一条（节选）　为了加强社会诚信建设，培育和践行社会主义核心价值观，提高社会信用水平，营造良好营商环境，保护信用主体的合法权益，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f085cebdfae_1 : Rule :=
  ⟨"加强社会诚信建设", "培育和践行社会主义核心价值观", ["提高社会信用水平", "营造良好营商环境", "保护信用主体的合法权益"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3f085cebdfae_1 (e : Evidence) :
    review check_3f085cebdfae_1 e = .allSupported ↔ aligned check_3f085cebdfae_1 e :=
  allSupported_iff check_3f085cebdfae_1 e
example : tests check_3f085cebdfae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、人才第一资源、创新第一动力的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会高质量发展，全面建设社会主义现代化大都市，根据《中华人民共和国科学技术进步法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31d3ab42cd18_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、人才第一资源、创新第一动力的作用", ["促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会高质量发展", "全面建设社会主义现代化大都市"], (some "根据《中华人民共和国科学技术进步法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_31d3ab42cd18_1 (e : Evidence) :
    review check_31d3ab42cd18_1 e = .allSupported ↔ aligned check_31d3ab42cd18_1 e :=
  allSupported_iff check_31d3ab42cd18_1 e
example : tests check_31d3ab42cd18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第一条（节选）　为了保障人民群众生命安全和身体健康，全面提升全社会应对突发公共卫生事件的能力，加快推进城市治理体系和治理能力现代化，根据有关法律、行政法规，结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_65f63c8970f6_1 : Rule :=
  ⟨"保障人民群众生命安全和身体健康", "全面提升全社会应对突发公共卫生事件的能力", ["加快推进城市治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_65f63c8970f6_1 (e : Evidence) :
    review check_65f63c8970f6_1 e = .allSupported ↔ aligned check_65f63c8970f6_1 e :=
  allSupported_iff check_65f63c8970f6_1 e
example : tests check_65f63c8970f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第一条（节选）　为了保障粮食有效供给，确保粮食安全，提高防范和抵御粮食安全风险能力，维护经济社会稳定，根据《中华人民共和国粮食安全保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23a30bbbffe6_1 : Rule :=
  ⟨"保障粮食有效供给", "确保粮食安全", ["提高防范和抵御粮食安全风险能力", "维护经济社会稳定"], (some "根据《中华人民共和国粮食安全保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_23a30bbbffe6_1 (e : Evidence) :
    review check_23a30bbbffe6_1 e = .allSupported ↔ aligned check_23a30bbbffe6_1 e :=
  allSupported_iff check_23a30bbbffe6_1 e
example : tests check_23a30bbbffe6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第一条（节选）　为了加强对红色资源的保护与传承，充分发挥红色资源在开展爱国主义教育、传承红色基因、培育和践行社会主义核心价值观中的重要作用，激发实现中华民族伟大复兴中国梦的强大精神力量，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73ae437a02ae_1 : Rule :=
  ⟨"加强对红色资源的保护与传承", "充分发挥红色资源在开展爱国主义教育、传承红色基因、培育和践行社会主义核心价值观中的重要作用", ["激发实现中华民族伟大复兴中国梦的强大精神力量"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_73ae437a02ae_1 (e : Evidence) :
    review check_73ae437a02ae_1 e = .allSupported ↔ aligned check_73ae437a02ae_1 e :=
  allSupported_iff check_73ae437a02ae_1 e
example : tests check_73ae437a02ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第一条（节选）　为加强统计管理，保障统计资料的准确性和及时性，发挥统计在国民经济和社会发展中的重要作用，促进经济和社会的健康发展，根据《中华人民共和国统计法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4f213ae6c14b_1 : Rule :=
  ⟨"加强统计管理", "保障统计资料的准确性和及时性", ["发挥统计在国民经济和社会发展中的重要作用", "促进经济和社会的健康发展"], (some "根据《中华人民共和国统计法》和有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_4f213ae6c14b_1 (e : Evidence) :
    review check_4f213ae6c14b_1 e = .allSupported ↔ aligned check_4f213ae6c14b_1 e :=
  allSupported_iff check_4f213ae6c14b_1 e
example : tests check_4f213ae6c14b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第一条（节选）　为了发展本市绿化事业，保护和改善生态环境，建设生态宜居城市，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_99faa2112e8c_1 : Rule :=
  ⟨"发展本市绿化事业", "保护和改善生态环境", ["建设生态宜居城市"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_99faa2112e8c_1 (e : Evidence) :
    review check_99faa2112e8c_1 e = .allSupported ↔ aligned check_99faa2112e8c_1 e :=
  allSupported_iff check_99faa2112e8c_1 e
example : tests check_99faa2112e8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第一条（节选）　为适应老龄化社会的发展要求，保障老年人继续受教育的权利，促进老年人教育事业的发展，完善终身教育体系，根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c21e014ad3a_1 : Rule :=
  ⟨"适应老龄化社会的发展要求", "保障老年人继续受教育的权利", ["促进老年人教育事业的发展", "完善终身教育体系"], (some "根据《中华人民共和国教育法》、《中华人民共和国老年人权益保障法》"), (some "结合本市实际")⟩
theorem rule_6c21e014ad3a_1 (e : Evidence) :
    review check_6c21e014ad3a_1 e = .allSupported ↔ aligned check_6c21e014ad3a_1 e :=
  allSupported_iff check_6c21e014ad3a_1 e
example : tests check_6c21e014ad3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第一条（节选）　为了促进职业教育产教融合，推动教育、人才与产业、创新有机衔接，推进社会主义现代化大都市建设，根据《中华人民共和国职业教育法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d81165adba48_1 : Rule :=
  ⟨"促进职业教育产教融合", "推动教育、人才与产业、创新有机衔接", ["推进社会主义现代化大都市建设"], (some "根据《中华人民共和国职业教育法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d81165adba48_1 (e : Evidence) :
    review check_d81165adba48_1 e = .allSupported ↔ aligned check_d81165adba48_1 e :=
  allSupported_iff check_d81165adba48_1 e
example : tests check_d81165adba48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第一条（节选）　为了加强肥料管理，保障农产品质量安全，保护农业生产和生态环境，维护农民合法权益，根据《中华人民共和国农业法》、《中华人民共和国农产品质量安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f226822ee1b4_1 : Rule :=
  ⟨"加强肥料管理", "保障农产品质量安全", ["保护农业生产和生态环境", "维护农民合法权益"], (some "根据《中华人民共和国农业法》、《中华人民共和国农产品质量安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f226822ee1b4_1 (e : Evidence) :
    review check_f226822ee1b4_1 e = .allSupported ↔ aligned check_f226822ee1b4_1 e :=
  allSupported_iff check_f226822ee1b4_1 e
example : tests check_f226822ee1b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第一条（节选）　为加强节约用水管理，科学合理利用水资源，推动全社会节约水资源，提高用水效率和效益，保护和改善生态环境，促进经济社会可持续发展，依据《中华人民共和国水法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4d01c3ceb63c_1 : Rule :=
  ⟨"加强节约用水管理", "科学合理利用水资源", ["推动全社会节约水资源", "提高用水效率和效益", "保护和改善生态环境", "促进经济社会可持续发展"], (some "依据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_4d01c3ceb63c_1 (e : Evidence) :
    review check_4d01c3ceb63c_1 e = .allSupported ↔ aligned check_4d01c3ceb63c_1 e :=
  allSupported_iff check_4d01c3ceb63c_1 e
example : tests check_4d01c3ceb63c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》等有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_bd5974a5473a_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》等有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_bd5974a5473a_1 (e : Evidence) :
    review check_bd5974a5473a_1 e = .allSupported ↔ aligned check_bd5974a5473a_1 e :=
  allSupported_iff check_bd5974a5473a_1 e
example : tests check_bd5974a5473a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第一条（节选）　为加强本市蓄滞洪区的安全、建设管理，发挥蓄滞洪区的功能，减少分滞洪水淹没损失，保障经济建设和人民生命财产安全，根据《中华人民共和国水法》及其他有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_0445e0254d69_1 : Rule :=
  ⟨"加强本市蓄滞洪区的安全、建设管理", "发挥蓄滞洪区的功能", ["减少分滞洪水淹没损失", "保障经济建设和人民生命财产安全"], (some "根据《中华人民共和国水法》及其他有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_0445e0254d69_1 (e : Evidence) :
    review check_0445e0254d69_1 e = .allSupported ↔ aligned check_0445e0254d69_1 e :=
  allSupported_iff check_0445e0254d69_1 e
example : tests check_0445e0254d69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第一条（节选）　为了倡导见义勇为精神，弘扬社会正气，培育和践行社会主义核心价值观，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_43572fc1f7f1_1 : Rule :=
  ⟨"倡导见义勇为精神", "弘扬社会正气", ["培育和践行社会主义核心价值观"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际情况")⟩
theorem rule_43572fc1f7f1_1 (e : Evidence) :
    review check_43572fc1f7f1_1 e = .allSupported ↔ aligned check_43572fc1f7f1_1 e :=
  allSupported_iff check_43572fc1f7f1_1 e
example : tests check_43572fc1f7f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，维护社会经济秩序，根据国家有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7a93d9ae69e7_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["维护社会经济秩序"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_7a93d9ae69e7_1 (e : Evidence) :
    review check_7a93d9ae69e7_1 e = .allSupported ↔ aligned check_7a93d9ae69e7_1 e :=
  allSupported_iff check_7a93d9ae69e7_1 e
example : tests check_7a93d9ae69e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第一条（节选）　为了规范轨道交通运营管理，保障运营安全，维护乘客合法权益，根据国家有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1d7edb43805_1 : Rule :=
  ⟨"规范轨道交通运营管理", "保障运营安全", ["维护乘客合法权益"], (some "根据国家有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c1d7edb43805_1 (e : Evidence) :
    review check_c1d7edb43805_1 e = .allSupported ↔ aligned check_c1d7edb43805_1 e :=
  allSupported_iff check_c1d7edb43805_1 e
example : tests check_c1d7edb43805_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第一条（节选）　为了加强道路交通安全管理，预防和减少道路交通事故，保护人身和财产安全，根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a97898b6f428_1 : Rule :=
  ⟨"加强道路交通安全管理", "预防和减少道路交通事故", ["保护人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a97898b6f428_1 (e : Evidence) :
    review check_a97898b6f428_1 e = .allSupported ↔ aligned check_a97898b6f428_1 e :=
  allSupported_iff check_a97898b6f428_1 e
example : tests check_a97898b6f428_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b31ded5f9ff3_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b31ded5f9ff3_1 (e : Evidence) :
    review check_b31ded5f9ff3_1 e = .allSupported ↔ aligned check_b31ded5f9ff3_1 e :=
  allSupported_iff check_b31ded5f9ff3_1 e
example : tests check_b31ded5f9ff3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第一条（节选）　为了加强长城保护，规范长城利用，弘扬长城精神，传承长城文化，根据《中华人民共和国文物保护法》、《长城保护条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64f87b800f49_1 : Rule :=
  ⟨"加强长城保护", "规范长城利用", ["弘扬长城精神", "传承长城文化"], (some "根据《中华人民共和国文物保护法》、《长城保护条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_64f87b800f49_1 (e : Evidence) :
    review check_64f87b800f49_1 e = .allSupported ↔ aligned check_64f87b800f49_1 e :=
  allSupported_iff check_64f87b800f49_1 e
example : tests check_64f87b800f49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，继承和弘扬中华优秀传统文化，坚定文化自信，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_15cc1f10c5cf_1 : Rule :=
  ⟨"加强对非物质文化遗产的保护", "继承和弘扬中华优秀传统文化", ["坚定文化自信"], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_15cc1f10c5cf_1 (e : Evidence) :
    review check_15cc1f10c5cf_1 e = .allSupported ↔ aligned check_15cc1f10c5cf_1 e :=
  allSupported_iff check_15cc1f10c5cf_1 e
example : tests check_15cc1f10c5cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第一条（节选）　为了预防和治理校园欺凌，保护学生身心健康，保障校园良好的教育环境，推动平安校园、文明校园建设，根据法律、法规的有关规定，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_7c815777aa26_1 : Rule :=
  ⟨"预防和治理校园欺凌", "保护学生身心健康", ["保障校园良好的教育环境", "推动平安校园、文明校园建设"], (some "根据法律、法规的有关规定"), (some "结合本市实际情况")⟩
theorem rule_7c815777aa26_1 (e : Evidence) :
    review check_7c815777aa26_1 e = .allSupported ↔ aligned check_7c815777aa26_1 e :=
  allSupported_iff check_7c815777aa26_1 e
example : tests check_7c815777aa26_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第一条（节选）　为了营造有利于未成年人健康成长的环境，促进未成年人养成良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7748fcb17c58_1 : Rule :=
  ⟨"营造有利于未成年人健康成长的环境", "促进未成年人养成良好品行", ["有效预防未成年人违法犯罪"], (some "根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规规定"), (some "结合本市实际情况")⟩
theorem rule_7748fcb17c58_1 (e : Evidence) :
    review check_7748fcb17c58_1 e = .allSupported ↔ aligned check_7748fcb17c58_1 e :=
  allSupported_iff check_7748fcb17c58_1 e
example : tests check_7748fcb17c58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》、《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法实施条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_19272fb95564_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》、《中华人民共和国农产品质量安全法》、《中华人民共和国食品安全法实施条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_19272fb95564_1 (e : Evidence) :
    review check_19272fb95564_1 e = .allSupported ↔ aligned check_19272fb95564_1 e :=
  allSupported_iff check_19272fb95564_1 e
example : tests check_19272fb95564_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第一条（节选）　为促进高新技术产业的发展，加快天津新技术产业园区的建设，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_680d457bf860_1 : Rule :=
  ⟨"促进高新技术产业的发展", "加快天津新技术产业园区的建设", [], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_680d457bf860_1 (e : Evidence) :
    review check_680d457bf860_1 e = .allSupported ↔ aligned check_680d457bf860_1 e :=
  allSupported_iff check_680d457bf860_1 e
example : tests check_680d457bf860_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第一条（节选）　为了加强天津港口管理，维护港口安全与经营秩序，促进港产城融合发展，推动北方国际航运核心区建设，推进高水平对外开放，根据《中华人民共和国港口法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82fe368a224f_1 : Rule :=
  ⟨"加强天津港口管理", "维护港口安全与经营秩序", ["促进港产城融合发展", "推动北方国际航运核心区建设", "推进高水平对外开放"], (some "根据《中华人民共和国港口法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_82fe368a224f_1 (e : Evidence) :
    review check_82fe368a224f_1 e = .allSupported ↔ aligned check_82fe368a224f_1 e :=
  allSupported_iff check_82fe368a224f_1 e
example : tests check_82fe368a224f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第一条（节选）　为了保障和促进天津滨海新区开发开放，进一步推进天津滨海新区高质量发展，发挥天津滨海新区的示范带动和支撑引领作用，根据法律、行政法规和有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cc4e70e5bb8_1 : Rule :=
  ⟨"保障和促进天津滨海新区开发开放", "进一步推进天津滨海新区高质量发展", ["发挥天津滨海新区的示范带动和支撑引领作用"], (some "根据法律、行政法规和有关规定"), (some "结合本市实际")⟩
theorem rule_3cc4e70e5bb8_1 (e : Evidence) :
    review check_3cc4e70e5bb8_1 e = .allSupported ↔ aligned check_3cc4e70e5bb8_1 e :=
  allSupported_iff check_3cc4e70e5bb8_1 e
example : tests check_3cc4e70e5bb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
