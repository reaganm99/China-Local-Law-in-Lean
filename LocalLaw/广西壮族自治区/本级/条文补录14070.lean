import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四十一条（节选）　国有科技无形资产占有单位违反本条例第十八条规定，应当进行科技无形资产评估而未进行评估的，由国有资产管理行政主管部门依照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_c787f8783220_41 : Rule :=
  ⟨"国有科技无形资产占有单位违反本条例第十八条规定，应当进行科技无形资产评估而未进行评估的，由国有资产管理行政主管部门", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_c787f8783220_41 (e : Evidence) :
    documented check_c787f8783220_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_c787f8783220_41.matter = .yes ∧
      e.identified check_c787f8783220_41.basis = .yes ∧ e.fits check_c787f8783220_41.matter check_c787f8783220_41.basis = .yes ∧
      condition check_c787f8783220_41.mode e = true ∧ e.performed check_c787f8783220_41.basis check_c787f8783220_41.action = .yes :=
  documented_iff check_c787f8783220_41 e
example : tests check_c787f8783220_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第四十三条（节选）　违反有关发票使用规定的，由税务机关依照国家有关规定处理。
转引依据与办理记录
-/
def check_c787f8783220_43 : Rule :=
  ⟨"违反有关发票使用规定的，由税务机关", "国家有关规定", "处理", .direct⟩
theorem rule_c787f8783220_43 (e : Evidence) :
    documented check_c787f8783220_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_c787f8783220_43.matter = .yes ∧
      e.identified check_c787f8783220_43.basis = .yes ∧ e.fits check_c787f8783220_43.matter check_c787f8783220_43.basis = .yes ∧
      condition check_c787f8783220_43.mode e = true ∧ e.performed check_c787f8783220_43.basis check_c787f8783220_43.action = .yes :=
  documented_iff check_c787f8783220_43 e
example : tests check_c787f8783220_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十八条（节选）　投资项目可以通过市场化交易方式降低用电成本的，依照有关规定享受电价优惠政策。
转引依据与办理记录
-/
def check_589507efeda6_28 : Rule :=
  ⟨"投资项目可以通过市场化交易方式降低用电成本的，", "有关规定", "享受电价优惠政策", .direct⟩
theorem rule_589507efeda6_28 (e : Evidence) :
    documented check_589507efeda6_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_589507efeda6_28.matter = .yes ∧
      e.identified check_589507efeda6_28.basis = .yes ∧ e.fits check_589507efeda6_28.matter check_589507efeda6_28.basis = .yes ∧
      condition check_589507efeda6_28.mode e = true ∧ e.performed check_589507efeda6_28.basis check_589507efeda6_28.action = .yes :=
  documented_iff check_589507efeda6_28 e
example : tests check_589507efeda6_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十九条（节选）　对投资者引进的高层次人才、优秀专业技术和技能人员，按照投资所在地相关政策规定给予支持。
转引依据与办理记录
-/
def check_589507efeda6_29 : Rule :=
  ⟨"对投资者引进的高层次人才、优秀专业技术和技能人员，", "投资所在地相关政策规定", "给予支持", .direct⟩
theorem rule_589507efeda6_29 (e : Evidence) :
    documented check_589507efeda6_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_589507efeda6_29.matter = .yes ∧
      e.identified check_589507efeda6_29.basis = .yes ∧ e.fits check_589507efeda6_29.matter check_589507efeda6_29.basis = .yes ∧
      condition check_589507efeda6_29.mode e = true ∧ e.performed check_589507efeda6_29.basis check_589507efeda6_29.action = .yes :=
  documented_iff check_589507efeda6_29 e
example : tests check_589507efeda6_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十条（节选）　抗旱预案需要修改的，应当按照原批准程序报原批准机关批准。
转引依据与办理记录
-/
def check_3c0ff846b905_10 : Rule :=
  ⟨"抗旱预案需要修改的，应当", "原批准程序", "报原批准机关批准", .direct⟩
theorem rule_3c0ff846b905_10 (e : Evidence) :
    documented check_3c0ff846b905_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c0ff846b905_10.matter = .yes ∧
      e.identified check_3c0ff846b905_10.basis = .yes ∧ e.fits check_3c0ff846b905_10.matter check_3c0ff846b905_10.basis = .yes ∧
      condition check_3c0ff846b905_10.mode e = true ∧ e.performed check_3c0ff846b905_10.basis check_3c0ff846b905_10.action = .yes :=
  documented_iff check_3c0ff846b905_10 e
example : tests check_3c0ff846b905_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十二条（节选）　统一调度企业、事业单位和个人自备水源的，依照前款规定给予补偿。
转引依据与办理记录
-/
def check_3c0ff846b905_22 : Rule :=
  ⟨"统一调度企业、事业单位和个人自备水源的，", "前款规定", "给予补偿", .direct⟩
theorem rule_3c0ff846b905_22 (e : Evidence) :
    documented check_3c0ff846b905_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c0ff846b905_22.matter = .yes ∧
      e.identified check_3c0ff846b905_22.basis = .yes ∧ e.fits check_3c0ff846b905_22.matter check_3c0ff846b905_22.basis = .yes ∧
      condition check_3c0ff846b905_22.mode e = true ∧ e.performed check_3c0ff846b905_22.basis check_3c0ff846b905_22.action = .yes :=
  documented_iff check_3c0ff846b905_22 e
example : tests check_3c0ff846b905_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第三十条（节选）　国家机关、社会团体、事业单位收取本办法第十二条、第十三条、第十四条、第十五条规定以外的其他非经营服务性收入使用的收据，其管理参照本办法执行。
参照依据与可比性记录
-/
def check_a4b86dedb239_30 : Rule :=
  ⟨"国家机关、社会团体、事业单位收取本办法第十二条、第十三条、第十四条、第十五条规定以外的其他非经营服务性收入使用的收据，其管理", "本办法", "执行", .reference⟩
theorem rule_a4b86dedb239_30 (e : Evidence) :
    documented check_a4b86dedb239_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_a4b86dedb239_30.matter = .yes ∧
      e.identified check_a4b86dedb239_30.basis = .yes ∧ e.fits check_a4b86dedb239_30.matter check_a4b86dedb239_30.basis = .yes ∧
      condition check_a4b86dedb239_30.mode e = true ∧ e.performed check_a4b86dedb239_30.basis check_a4b86dedb239_30.action = .yes :=
  documented_iff check_a4b86dedb239_30 e
example : tests check_a4b86dedb239_30 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第四条（节选）　政府非税收入的项目和标准，根据法律、法规、规章以及国家和自治区的有关规定予以确定。
转引依据与办理记录
-/
def check_875437753adb_4 : Rule :=
  ⟨"政府非税收入的项目和标准，", "法律、法规、规章以及国家和自治区的有关规定", "予以确定", .direct⟩
theorem rule_875437753adb_4 (e : Evidence) :
    documented check_875437753adb_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_875437753adb_4.matter = .yes ∧
      e.identified check_875437753adb_4.basis = .yes ∧ e.fits check_875437753adb_4.matter check_875437753adb_4.basis = .yes ∧
      condition check_875437753adb_4.mode e = true ∧ e.performed check_875437753adb_4.basis check_875437753adb_4.action = .yes :=
  documented_iff check_875437753adb_4 e
example : tests check_875437753adb_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十三条（节选）　企业可以按照国家有关规定对严重不文明行为人和屡次实施不文明行为人暂时停止提供服务或者限制其接受服务。
转引依据与办理记录
-/
def check_641e3d33b94c_63 : Rule :=
  ⟨"企业可以", "国家有关规定", "对严重不文明行为人和屡次实施不文明行为人暂时停止提供服务或者限制其接受服务", .direct⟩
theorem rule_641e3d33b94c_63 (e : Evidence) :
    documented check_641e3d33b94c_63 e = true ↔ e.sameVersion = true ∧ e.inScope check_641e3d33b94c_63.matter = .yes ∧
      e.identified check_641e3d33b94c_63.basis = .yes ∧ e.fits check_641e3d33b94c_63.matter check_641e3d33b94c_63.basis = .yes ∧
      condition check_641e3d33b94c_63.mode e = true ∧ e.performed check_641e3d33b94c_63.basis check_641e3d33b94c_63.action = .yes :=
  documented_iff check_641e3d33b94c_63 e
example : tests check_641e3d33b94c_63 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第六条（节选）　对具有历史、艺术、科学价值的不可移动文物，应当依照《中华人民共和国文物保护法》的规定，核定公布为文物保护单位。
转引依据与办理记录
-/
def check_9a7551d8aa07_6 : Rule :=
  ⟨"对具有历史、艺术、科学价值的不可移动文物，应当", "《中华人民共和国文物保护法》的规定", "核定公布为文物保护单位", .direct⟩
theorem rule_9a7551d8aa07_6 (e : Evidence) :
    documented check_9a7551d8aa07_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a7551d8aa07_6.matter = .yes ∧
      e.identified check_9a7551d8aa07_6.basis = .yes ∧ e.fits check_9a7551d8aa07_6.matter check_9a7551d8aa07_6.basis = .yes ∧
      condition check_9a7551d8aa07_6.mode e = true ∧ e.performed check_9a7551d8aa07_6.basis check_9a7551d8aa07_6.action = .yes :=
  documented_iff check_9a7551d8aa07_6 e
example : tests check_9a7551d8aa07_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十五条（节选）　需要进行考古发掘的，应当按照国家规定履行报批手续。
转引依据与办理记录
-/
def check_9a7551d8aa07_15 : Rule :=
  ⟨"需要进行考古发掘的，应当", "国家规定", "履行报批手续", .direct⟩
theorem rule_9a7551d8aa07_15 (e : Evidence) :
    documented check_9a7551d8aa07_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a7551d8aa07_15.matter = .yes ∧
      e.identified check_9a7551d8aa07_15.basis = .yes ∧ e.fits check_9a7551d8aa07_15.matter check_9a7551d8aa07_15.basis = .yes ∧
      condition check_9a7551d8aa07_15.mode e = true ∧ e.performed check_9a7551d8aa07_15.basis check_9a7551d8aa07_15.action = .yes :=
  documented_iff check_9a7551d8aa07_15 e
example : tests check_9a7551d8aa07_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第五条（节选）　对于污染无居民海岛环境，破坏无居民海岛生态的行为，法律规定的机关和有关组织可以依据《中华人民共和国民事诉讼法》《中华人民共和国环境保护法》等有关规定向人民法院提起诉讼。
转引依据与办理记录
-/
def check_33235bf33820_5 : Rule :=
  ⟨"对于污染无居民海岛环境，破坏无居民海岛生态的行为，法律规定的机关和有关组织可以", "《中华人民共和国民事诉讼法》《中华人民共和国环境保护法》等有关规定", "向人民法院提起诉讼", .direct⟩
theorem rule_33235bf33820_5 (e : Evidence) :
    documented check_33235bf33820_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_33235bf33820_5.matter = .yes ∧
      e.identified check_33235bf33820_5.basis = .yes ∧ e.fits check_33235bf33820_5.matter check_33235bf33820_5.basis = .yes ∧
      condition check_33235bf33820_5.mode e = true ∧ e.performed check_33235bf33820_5.basis check_33235bf33820_5.action = .yes :=
  documented_iff check_33235bf33820_5 e
example : tests check_33235bf33820_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十五条（节选）　无居民海岛使用金征收、减免和使用的具体办法，按照国家和自治区相关规定执行。
转引依据与办理记录
-/
def check_33235bf33820_25 : Rule :=
  ⟨"无居民海岛使用金征收、减免和使用的具体办法，", "国家和自治区相关规定", "执行", .direct⟩
theorem rule_33235bf33820_25 (e : Evidence) :
    documented check_33235bf33820_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_33235bf33820_25.matter = .yes ∧
      e.identified check_33235bf33820_25.basis = .yes ∧ e.fits check_33235bf33820_25.matter check_33235bf33820_25.basis = .yes ∧
      condition check_33235bf33820_25.mode e = true ∧ e.performed check_33235bf33820_25.basis check_33235bf33820_25.action = .yes :=
  documented_iff check_33235bf33820_25 e
example : tests check_33235bf33820_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十条（节选）　无居民海岛临时性使用批准文件的申请和批准，按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_33235bf33820_30 : Rule :=
  ⟨"无居民海岛临时性使用批准文件的申请和批准，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_33235bf33820_30 (e : Evidence) :
    documented check_33235bf33820_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_33235bf33820_30.matter = .yes ∧
      e.identified check_33235bf33820_30.basis = .yes ∧ e.fits check_33235bf33820_30.matter check_33235bf33820_30.basis = .yes ∧
      condition check_33235bf33820_30.mode e = true ∧ e.performed check_33235bf33820_30.basis check_33235bf33820_30.action = .yes :=
  documented_iff check_33235bf33820_30 e
example : tests check_33235bf33820_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十二条（节选）　无居民海岛使用权收回的补偿办法和标准，按照国家和自治区相关规定执行。
转引依据与办理记录
-/
def check_33235bf33820_32 : Rule :=
  ⟨"无居民海岛使用权收回的补偿办法和标准，", "国家和自治区相关规定", "执行", .direct⟩
theorem rule_33235bf33820_32 (e : Evidence) :
    documented check_33235bf33820_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_33235bf33820_32.matter = .yes ∧
      e.identified check_33235bf33820_32.basis = .yes ∧ e.fits check_33235bf33820_32.matter check_33235bf33820_32.basis = .yes ∧
      condition check_33235bf33820_32.mode e = true ∧ e.performed check_33235bf33820_32.basis check_33235bf33820_32.action = .yes :=
  documented_iff check_33235bf33820_32 e
example : tests check_33235bf33820_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三条（节选）　村民委员会选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持公开、公平、公正原则，依照法定程序进行。
转引依据与办理记录
-/
def check_94fa0fd9c1e6_3 : Rule :=
  ⟨"村民委员会选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持公开、公平、公正原则，", "法定程序", "进行", .direct⟩
theorem rule_94fa0fd9c1e6_3 (e : Evidence) :
    documented check_94fa0fd9c1e6_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_94fa0fd9c1e6_3.matter = .yes ∧
      e.identified check_94fa0fd9c1e6_3.basis = .yes ∧ e.fits check_94fa0fd9c1e6_3.matter check_94fa0fd9c1e6_3.basis = .yes ∧
      condition check_94fa0fd9c1e6_3.mode e = true ∧ e.performed check_94fa0fd9c1e6_3.basis check_94fa0fd9c1e6_3.action = .yes :=
  documented_iff check_94fa0fd9c1e6_3 e
example : tests check_94fa0fd9c1e6_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十四条（节选）　机关、团体、企业事业单位和其他组织的档案保管，参照前款规定办理。
参照依据与可比性记录
-/
def check_067042761f6a_14 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织的档案保管，", "前款规定", "办理", .reference⟩
theorem rule_067042761f6a_14 (e : Evidence) :
    documented check_067042761f6a_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_067042761f6a_14.matter = .yes ∧
      e.identified check_067042761f6a_14.basis = .yes ∧ e.fits check_067042761f6a_14.matter check_067042761f6a_14.basis = .yes ∧
      condition check_067042761f6a_14.mode e = true ∧ e.performed check_067042761f6a_14.basis check_067042761f6a_14.action = .yes :=
  documented_iff check_067042761f6a_14 e
example : tests check_067042761f6a_14 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十一条（节选）　经批准的骑楼街区重点保护区内建筑物重建，应当按照保护规划要求进行，保持骑楼建筑风格。
转引依据与办理记录
-/
def check_224adb9e9170_11 : Rule :=
  ⟨"经批准的骑楼街区重点保护区内建筑物重建，应当", "保护规划要求", "进行，保持骑楼建筑风格", .direct⟩
theorem rule_224adb9e9170_11 (e : Evidence) :
    documented check_224adb9e9170_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_224adb9e9170_11.matter = .yes ∧
      e.identified check_224adb9e9170_11.basis = .yes ∧ e.fits check_224adb9e9170_11.matter check_224adb9e9170_11.basis = .yes ∧
      condition check_224adb9e9170_11.mode e = true ∧ e.performed check_224adb9e9170_11.basis check_224adb9e9170_11.action = .yes :=
  documented_iff check_224adb9e9170_11 e
example : tests check_224adb9e9170_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十三条（节选）　骑楼街区重点保护区建筑物所有权人、使用权人应当按照骑楼建筑风格的保护要求，对骑楼建筑物进行修缮和保养。
转引依据与办理记录
-/
def check_224adb9e9170_13 : Rule :=
  ⟨"骑楼街区重点保护区建筑物所有权人、使用权人应当", "骑楼建筑风格的保护要求", "对骑楼建筑物进行修缮和保养", .direct⟩
theorem rule_224adb9e9170_13 (e : Evidence) :
    documented check_224adb9e9170_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_224adb9e9170_13.matter = .yes ∧
      e.identified check_224adb9e9170_13.basis = .yes ∧ e.fits check_224adb9e9170_13.matter check_224adb9e9170_13.basis = .yes ∧
      condition check_224adb9e9170_13.mode e = true ∧ e.performed check_224adb9e9170_13.basis check_224adb9e9170_13.action = .yes :=
  documented_iff check_224adb9e9170_13 e
example : tests check_224adb9e9170_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十七条（节选）　依法批准的建设项目需要占用墓地的，建设项目批准后，由县级以上人民政府对需要迁移的坟墓向社会公告，自然资源主管部门或者民政部门应当在开工前30日内通知死者亲属限期迁移，迁移费由建设单位按照国家有关规定执行。
转引依据与办理记录
-/
def check_357a4e09601b_17 : Rule :=
  ⟨"依法批准的建设项目需要占用墓地的，建设项目批准后，由县级以上人民政府对需要迁移的坟墓向社会公告，自然资源主管部门或者民政部门应当在开工前30日内通知死者亲属限期迁移，迁移费由建设单位", "国家有关规定", "执行", .direct⟩
theorem rule_357a4e09601b_17 (e : Evidence) :
    documented check_357a4e09601b_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_357a4e09601b_17.matter = .yes ∧
      e.identified check_357a4e09601b_17.basis = .yes ∧ e.fits check_357a4e09601b_17.matter check_357a4e09601b_17.basis = .yes ∧
      condition check_357a4e09601b_17.mode e = true ∧ e.performed check_357a4e09601b_17.basis check_357a4e09601b_17.action = .yes :=
  documented_iff check_357a4e09601b_17 e
example : tests check_357a4e09601b_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十九条（节选）　设立殡葬设施，法律、法规规定需办理其他审批、登记手续的，应当依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_357a4e09601b_19 : Rule :=
  ⟨"设立殡葬设施，法律、法规规定需办理其他审批、登记手续的，应当", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_357a4e09601b_19 (e : Evidence) :
    documented check_357a4e09601b_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_357a4e09601b_19.matter = .yes ∧
      e.identified check_357a4e09601b_19.basis = .yes ∧ e.fits check_357a4e09601b_19.matter check_357a4e09601b_19.basis = .yes ∧
      condition check_357a4e09601b_19.mode e = true ∧ e.performed check_357a4e09601b_19.basis check_357a4e09601b_19.action = .yes :=
  documented_iff check_357a4e09601b_19 e
example : tests check_357a4e09601b_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十一条（节选）　鼓励既有建筑按照绿色建筑标准进行改造。
转引依据与办理记录
-/
def check_bc71b5b9cbe7_31 : Rule :=
  ⟨"鼓励既有建筑", "绿色建筑标准", "进行改造", .direct⟩
theorem rule_bc71b5b9cbe7_31 (e : Evidence) :
    documented check_bc71b5b9cbe7_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc71b5b9cbe7_31.matter = .yes ∧
      e.identified check_bc71b5b9cbe7_31.basis = .yes ∧ e.fits check_bc71b5b9cbe7_31.matter check_bc71b5b9cbe7_31.basis = .yes ∧
      condition check_bc71b5b9cbe7_31.mode e = true ∧ e.performed check_bc71b5b9cbe7_31.basis check_bc71b5b9cbe7_31.action = .yes :=
  documented_iff check_bc71b5b9cbe7_31 e
example : tests check_bc71b5b9cbe7_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十二条（节选）　取得绿色建筑标识的项目，按照国家、自治区以及绿色建筑所在地市、县人民政府的规定享受奖励政策。
转引依据与办理记录
-/
def check_bc71b5b9cbe7_32 : Rule :=
  ⟨"取得绿色建筑标识的项目，", "国家、自治区以及绿色建筑所在地市、县人民政府的规定", "享受奖励政策", .direct⟩
theorem rule_bc71b5b9cbe7_32 (e : Evidence) :
    documented check_bc71b5b9cbe7_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc71b5b9cbe7_32.matter = .yes ∧
      e.identified check_bc71b5b9cbe7_32.basis = .yes ∧ e.fits check_bc71b5b9cbe7_32.matter check_bc71b5b9cbe7_32.basis = .yes ∧
      condition check_bc71b5b9cbe7_32.mode e = true ∧ e.performed check_bc71b5b9cbe7_32.basis check_bc71b5b9cbe7_32.action = .yes :=
  documented_iff check_bc71b5b9cbe7_32 e
example : tests check_bc71b5b9cbe7_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十五条（节选）　利用水利工程有偿供水的，管理单位应当按照自治区规定的收费标准收取水费。
转引依据与办理记录
-/
def check_2a70b631d5a6_25 : Rule :=
  ⟨"利用水利工程有偿供水的，管理单位应当", "自治区规定的收费标准", "收取水费", .direct⟩
theorem rule_2a70b631d5a6_25 (e : Evidence) :
    documented check_2a70b631d5a6_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_2a70b631d5a6_25.matter = .yes ∧
      e.identified check_2a70b631d5a6_25.basis = .yes ∧ e.fits check_2a70b631d5a6_25.matter check_2a70b631d5a6_25.basis = .yes ∧
      condition check_2a70b631d5a6_25.mode e = true ∧ e.performed check_2a70b631d5a6_25.basis check_2a70b631d5a6_25.action = .yes :=
  documented_iff check_2a70b631d5a6_25 e
example : tests check_2a70b631d5a6_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十八条（节选）　大中型水库（水电站）及对防洪安全有重大影响的小型水库的管理单位应当按照国家、自治区有关规定承担报汛任务。
转引依据与办理记录
-/
def check_11b53b821def_18 : Rule :=
  ⟨"大中型水库（水电站）及对防洪安全有重大影响的小型水库的管理单位应当", "国家、自治区有关规定", "承担报汛任务", .direct⟩
theorem rule_11b53b821def_18 (e : Evidence) :
    documented check_11b53b821def_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_11b53b821def_18.matter = .yes ∧
      e.identified check_11b53b821def_18.basis = .yes ∧ e.fits check_11b53b821def_18.matter check_11b53b821def_18.basis = .yes ∧
      condition check_11b53b821def_18.mode e = true ∧ e.performed check_11b53b821def_18.basis check_11b53b821def_18.action = .yes :=
  documented_iff check_11b53b821def_18 e
example : tests check_11b53b821def_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十三条（节选）　水文水资源调查评价成果，应当根据国家有关规定，由县级以上人民政府水行政主管部门或者其委托的水文机构组织审定。
转引依据与办理记录
-/
def check_11b53b821def_23 : Rule :=
  ⟨"水文水资源调查评价成果，应当", "国家有关规定", "由县级以上人民政府水行政主管部门或者其委托的水文机构组织审定", .direct⟩
theorem rule_11b53b821def_23 (e : Evidence) :
    documented check_11b53b821def_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_11b53b821def_23.matter = .yes ∧
      e.identified check_11b53b821def_23.basis = .yes ∧ e.fits check_11b53b821def_23.matter check_11b53b821def_23.basis = .yes ∧
      condition check_11b53b821def_23.mode e = true ∧ e.performed check_11b53b821def_23.basis check_11b53b821def_23.action = .yes :=
  documented_iff check_11b53b821def_23 e
example : tests check_11b53b821def_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第七条（节选）　经批准的水能资源开发利用规划，在实施过程中确需调整或者修改的，应当按照原编制审批程序办理。
转引依据与办理记录
-/
def check_dcc5af0d7460_7 : Rule :=
  ⟨"经批准的水能资源开发利用规划，在实施过程中确需调整或者修改的，应当", "原编制审批程序", "办理", .direct⟩
theorem rule_dcc5af0d7460_7 (e : Evidence) :
    documented check_dcc5af0d7460_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_dcc5af0d7460_7.matter = .yes ∧
      e.identified check_dcc5af0d7460_7.basis = .yes ∧ e.fits check_dcc5af0d7460_7.matter check_dcc5af0d7460_7.basis = .yes ∧
      condition check_dcc5af0d7460_7.mode e = true ∧ e.performed check_dcc5af0d7460_7.basis check_dcc5af0d7460_7.action = .yes :=
  documented_iff check_dcc5af0d7460_7 e
example : tests check_dcc5af0d7460_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十七条（节选）　水能资源开发利用项目建设使用土地和需要进行移民安置的，水能资源开发利用项目业主应当根据国家和自治区的有关规定办理相关手续，并做好征用土地补偿和移民安置工作。
转引依据与办理记录
-/
def check_dcc5af0d7460_27 : Rule :=
  ⟨"水能资源开发利用项目建设使用土地和需要进行移民安置的，水能资源开发利用项目业主应当", "国家和自治区的有关规定", "办理相关手续，并做好征用土地补偿和移民安置工作", .direct⟩
theorem rule_dcc5af0d7460_27 (e : Evidence) :
    documented check_dcc5af0d7460_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_dcc5af0d7460_27.matter = .yes ∧
      e.identified check_dcc5af0d7460_27.basis = .yes ∧ e.fits check_dcc5af0d7460_27.matter check_dcc5af0d7460_27.basis = .yes ∧
      condition check_dcc5af0d7460_27.mode e = true ∧ e.performed check_dcc5af0d7460_27.basis check_dcc5af0d7460_27.action = .yes :=
  documented_iff check_dcc5af0d7460_27 e
example : tests check_dcc5af0d7460_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第八条（节选）　省际水路旅客运输、省际水路货物运输的经营许可，按照国家有关规定办理。
转引依据与办理记录
-/
def check_df6a4cf76645_8 : Rule :=
  ⟨"省际水路旅客运输、省际水路货物运输的经营许可，", "国家有关规定", "办理", .direct⟩
theorem rule_df6a4cf76645_8 (e : Evidence) :
    documented check_df6a4cf76645_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_df6a4cf76645_8.matter = .yes ∧
      e.identified check_df6a4cf76645_8.basis = .yes ∧ e.fits check_df6a4cf76645_8.matter check_df6a4cf76645_8.basis = .yes ∧
      condition check_df6a4cf76645_8.mode e = true ∧ e.performed check_df6a4cf76645_8.basis check_df6a4cf76645_8.action = .yes :=
  documented_iff check_df6a4cf76645_8 e
example : tests check_df6a4cf76645_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十二条（节选）　水路运输经营者承担前款规定的指令性运输任务的，下达任务的人民政府应当按照有关规定给予公平、合理补偿。
转引依据与办理记录
-/
def check_df6a4cf76645_22 : Rule :=
  ⟨"水路运输经营者承担前款规定的指令性运输任务的，下达任务的人民政府应当", "有关规定", "给予公平、合理补偿", .direct⟩
theorem rule_df6a4cf76645_22 (e : Evidence) :
    documented check_df6a4cf76645_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_df6a4cf76645_22.matter = .yes ∧
      e.identified check_df6a4cf76645_22.basis = .yes ∧ e.fits check_df6a4cf76645_22.matter check_df6a4cf76645_22.basis = .yes ∧
      condition check_df6a4cf76645_22.mode e = true ∧ e.performed check_df6a4cf76645_22.basis check_df6a4cf76645_22.action = .yes :=
  documented_iff check_df6a4cf76645_22 e
example : tests check_df6a4cf76645_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十二条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照国家、自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_0418f6275e43_12 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "国家、自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_0418f6275e43_12 (e : Evidence) :
    documented check_0418f6275e43_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_0418f6275e43_12.matter = .yes ∧
      e.identified check_0418f6275e43_12.basis = .yes ∧ e.fits check_0418f6275e43_12.matter check_0418f6275e43_12.basis = .yes ∧
      condition check_0418f6275e43_12.mode e = true ∧ e.performed check_0418f6275e43_12.basis check_0418f6275e43_12.action = .yes :=
  documented_iff check_0418f6275e43_12 e
example : tests check_0418f6275e43_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十二条（节选）　海域使用金标准、征收、减免和使用管理，按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_ed6d36e39005_22 : Rule :=
  ⟨"海域使用金标准、征收、减免和使用管理，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_ed6d36e39005_22 (e : Evidence) :
    documented check_ed6d36e39005_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_ed6d36e39005_22.matter = .yes ∧
      e.identified check_ed6d36e39005_22.basis = .yes ∧ e.fits check_ed6d36e39005_22.matter check_ed6d36e39005_22.basis = .yes ∧
      condition check_ed6d36e39005_22.mode e = true ∧ e.performed check_ed6d36e39005_22.basis check_ed6d36e39005_22.action = .yes :=
  documented_iff check_ed6d36e39005_22 e
example : tests check_ed6d36e39005_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十七条（节选）　自治区人民政府海洋行政主管部门对涉及无居民海岛周边海域开发利用，应当指导有关部门和单位根据项目所在地的海洋生态环境、经济社会发展状况以及项目的建设内容，对海域与海岛进行整体规划、整体开发利用，并在海域和海岛审批制度上做好衔接。
转引依据与办理记录
-/
def check_ed6d36e39005_37 : Rule :=
  ⟨"自治区人民政府海洋行政主管部门对涉及无居民海岛周边海域开发利用，应当指导有关部门和单位", "项目所在地的海洋生态环境、经济社会发展状况以及项目的建设内容", "对海域与海岛进行整体规划、整体开发利用，并在海域和海岛审批制度上做好衔接", .direct⟩
theorem rule_ed6d36e39005_37 (e : Evidence) :
    documented check_ed6d36e39005_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_ed6d36e39005_37.matter = .yes ∧
      e.identified check_ed6d36e39005_37.basis = .yes ∧ e.fits check_ed6d36e39005_37.matter check_ed6d36e39005_37.basis = .yes ∧
      condition check_ed6d36e39005_37.mode e = true ∧ e.performed check_ed6d36e39005_37.basis check_ed6d36e39005_37.action = .yes :=
  documented_iff check_ed6d36e39005_37 e
example : tests check_ed6d36e39005_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二条（节选）　在本自治区管辖海域以外，造成本自治区管辖海域污染和海洋生态环境破坏的，按照国家有关法律和本条例执行。
转引依据与办理记录
-/
def check_14f0bb271a82_2 : Rule :=
  ⟨"在本自治区管辖海域以外，造成本自治区管辖海域污染和海洋生态环境破坏的，", "国家有关法律和本条例", "执行", .direct⟩
theorem rule_14f0bb271a82_2 (e : Evidence) :
    documented check_14f0bb271a82_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_14f0bb271a82_2.matter = .yes ∧
      e.identified check_14f0bb271a82_2.basis = .yes ∧ e.fits check_14f0bb271a82_2.matter check_14f0bb271a82_2.basis = .yes ∧
      condition check_14f0bb271a82_2.mode e = true ∧ e.performed check_14f0bb271a82_2.basis check_14f0bb271a82_2.action = .yes :=
  documented_iff check_14f0bb271a82_2 e
example : tests check_14f0bb271a82_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第八条（节选）　自治区人民政府海洋行政主管部门应当会同环境保护、标准化等行政主管部门，根据自治区海洋环境质量状况和经济技术条件，对国家海洋环境质量标准中未作规定的项目，拟定自治区海洋环境质量标准，报自治区人民政府批准和公布后实施。
转引依据与办理记录
-/
def check_14f0bb271a82_8 : Rule :=
  ⟨"自治区人民政府海洋行政主管部门应当会同环境保护、标准化等行政主管部门，", "自治区海洋环境质量状况和经济技术条件", "对国家海洋环境质量标准中未作规定的项目，拟定自治区海洋环境质量标准，报自治区人民政府批准和公布后实施", .direct⟩
theorem rule_14f0bb271a82_8 (e : Evidence) :
    documented check_14f0bb271a82_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_14f0bb271a82_8.matter = .yes ∧
      e.identified check_14f0bb271a82_8.basis = .yes ∧ e.fits check_14f0bb271a82_8.matter check_14f0bb271a82_8.basis = .yes ∧
      condition check_14f0bb271a82_8.mode e = true ∧ e.performed check_14f0bb271a82_8.basis check_14f0bb271a82_8.action = .yes :=
  documented_iff check_14f0bb271a82_8 e
example : tests check_14f0bb271a82_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十四条（节选）　经营者向消费者提供商品或者服务使用格式条款的，格式条款的制定、使用应当遵守《中华人民共和国合同法》《广西壮族自治区合同格式条款监督管理条例》的有关规定，对与消费者权益有重大关系的条款，应当以显著方式提示消费者，并按照消费者的要求予以说明。
转引依据与办理记录
-/
def check_806d2f66e240_24 : Rule :=
  ⟨"经营者向消费者提供商品或者服务使用格式条款的，格式条款的制定、使用应当遵守《中华人民共和国合同法》《广西壮族自治区合同格式条款监督管理条例》的有关规定，对与消费者权益有重大关系的条款，应当以显著方式提示消费者，并", "消费者的要求", "予以说明", .direct⟩
theorem rule_806d2f66e240_24 (e : Evidence) :
    documented check_806d2f66e240_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_806d2f66e240_24.matter = .yes ∧
      e.identified check_806d2f66e240_24.basis = .yes ∧ e.fits check_806d2f66e240_24.matter check_806d2f66e240_24.basis = .yes ∧
      condition check_806d2f66e240_24.mode e = true ∧ e.performed check_806d2f66e240_24.basis check_806d2f66e240_24.action = .yes :=
  documented_iff check_806d2f66e240_24 e
example : tests check_806d2f66e240_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十八条（节选）　美容、美发、美体、保健、洗浴达不到约定或者承诺效果的，应当按照消费者的要求给予重作或者退还已收取的费用。
转引依据与办理记录
-/
def check_806d2f66e240_38 : Rule :=
  ⟨"美容、美发、美体、保健、洗浴达不到约定或者承诺效果的，应当", "消费者的要求", "给予重作或者退还已收取的费用", .direct⟩
theorem rule_806d2f66e240_38 (e : Evidence) :
    documented check_806d2f66e240_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_806d2f66e240_38.matter = .yes ∧
      e.identified check_806d2f66e240_38.basis = .yes ∧ e.fits check_806d2f66e240_38.matter check_806d2f66e240_38.basis = .yes ∧
      condition check_806d2f66e240_38.mode e = true ∧ e.performed check_806d2f66e240_38.basis check_806d2f66e240_38.action = .yes :=
  documented_iff check_806d2f66e240_38 e
example : tests check_806d2f66e240_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十五条（节选）　消费者权益保护委员会工作人员不履行职责或者偏袒、包庇侵害消费者合法权益的经营者的，由其所在的消费者权益保护委员会依据章程和有关规定处理。
转引依据与办理记录
-/
def check_806d2f66e240_65 : Rule :=
  ⟨"消费者权益保护委员会工作人员不履行职责或者偏袒、包庇侵害消费者合法权益的经营者的，由其所在的消费者权益保护委员会", "章程和有关规定", "处理", .direct⟩
theorem rule_806d2f66e240_65 (e : Evidence) :
    documented check_806d2f66e240_65 e = true ↔ e.sameVersion = true ∧ e.inScope check_806d2f66e240_65.matter = .yes ∧
      e.identified check_806d2f66e240_65.basis = .yes ∧ e.fits check_806d2f66e240_65.matter check_806d2f66e240_65.basis = .yes ∧
      condition check_806d2f66e240_65.mode e = true ∧ e.performed check_806d2f66e240_65.basis check_806d2f66e240_65.action = .yes :=
  documented_iff check_806d2f66e240_65 e
example : tests check_806d2f66e240_65 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十一条（节选）　建造、改装、购置、进口渔业船舶，应当按照国家有关规定报县级以上人民政府渔业行政主管部门批准。
转引依据与办理记录
-/
def check_ea0fab5e7bb2_21 : Rule :=
  ⟨"建造、改装、购置、进口渔业船舶，应当", "国家有关规定", "报县级以上人民政府渔业行政主管部门批准", .direct⟩
theorem rule_ea0fab5e7bb2_21 (e : Evidence) :
    documented check_ea0fab5e7bb2_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_ea0fab5e7bb2_21.matter = .yes ∧
      e.identified check_ea0fab5e7bb2_21.basis = .yes ∧ e.fits check_ea0fab5e7bb2_21.matter check_ea0fab5e7bb2_21.basis = .yes ∧
      condition check_ea0fab5e7bb2_21.mode e = true ∧ e.performed check_ea0fab5e7bb2_21.basis check_ea0fab5e7bb2_21.action = .yes :=
  documented_iff check_ea0fab5e7bb2_21 e
example : tests check_ea0fab5e7bb2_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十二条（节选）　在港口规划区内建设港口设施需要使用港口非深水岸线的，申请人应当向港口所在地设区的市港口行政管理部门提出书面申请，由该港口行政管理部门征求同级人民政府有关部门和海事管理机构意见后，报自治区交通运输行政主管部门按照国家有关规定审批。
转引依据与办理记录
-/
def check_e68db408a5d3_12 : Rule :=
  ⟨"在港口规划区内建设港口设施需要使用港口非深水岸线的，申请人应当向港口所在地设区的市港口行政管理部门提出书面申请，由该港口行政管理部门征求同级人民政府有关部门和海事管理机构意见后，报自治区交通运输行政主管部门", "国家有关规定", "审批", .direct⟩
theorem rule_e68db408a5d3_12 (e : Evidence) :
    documented check_e68db408a5d3_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_e68db408a5d3_12.matter = .yes ∧
      e.identified check_e68db408a5d3_12.basis = .yes ∧ e.fits check_e68db408a5d3_12.matter check_e68db408a5d3_12.basis = .yes ∧
      condition check_e68db408a5d3_12.mode e = true ∧ e.performed check_e68db408a5d3_12.basis check_e68db408a5d3_12.action = .yes :=
  documented_iff check_e68db408a5d3_12 e
example : tests check_e68db408a5d3_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十条（节选）　新建、改建、扩建和技术改造港口建设项目以及港口生产经营应当按照国家规定进行港口安全评价。
转引依据与办理记录
-/
def check_e68db408a5d3_30 : Rule :=
  ⟨"新建、改建、扩建和技术改造港口建设项目以及港口生产经营应当", "国家规定", "进行港口安全评价", .direct⟩
theorem rule_e68db408a5d3_30 (e : Evidence) :
    documented check_e68db408a5d3_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_e68db408a5d3_30.matter = .yes ∧
      e.identified check_e68db408a5d3_30.basis = .yes ∧ e.fits check_e68db408a5d3_30.matter check_e68db408a5d3_30.basis = .yes ∧
      condition check_e68db408a5d3_30.mode e = true ∧ e.performed check_e68db408a5d3_30.basis check_e68db408a5d3_30.action = .yes :=
  documented_iff check_e68db408a5d3_30 e
example : tests check_e68db408a5d3_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十八条（节选）　对本自治区内烟草专卖行政主管部门发放的许可证，在其有效期内需变更负责人、经营范围或者经营地点的，必须按照自治区烟草专卖行政主管部门和发证机关的有关规定办理变更手续。
转引依据与办理记录
-/
def check_4d61dcf6cbba_28 : Rule :=
  ⟨"对本自治区内烟草专卖行政主管部门发放的许可证，在其有效期内需变更负责人、经营范围或者经营地点的，必须", "自治区烟草专卖行政主管部门和发证机关的有关规定", "办理变更手续", .direct⟩
theorem rule_4d61dcf6cbba_28 (e : Evidence) :
    documented check_4d61dcf6cbba_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_4d61dcf6cbba_28.matter = .yes ∧
      e.identified check_4d61dcf6cbba_28.basis = .yes ∧ e.fits check_4d61dcf6cbba_28.matter check_4d61dcf6cbba_28.basis = .yes ∧
      condition check_4d61dcf6cbba_28.mode e = true ∧ e.performed check_4d61dcf6cbba_28.basis check_4d61dcf6cbba_28.action = .yes :=
  documented_iff check_4d61dcf6cbba_28 e
example : tests check_4d61dcf6cbba_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十五条（节选）　燃气价格及服务收费标准的制定和调整，按照价格法律、法规的有关规定执行。
转引依据与办理记录
-/
def check_b298f7706940_35 : Rule :=
  ⟨"燃气价格及服务收费标准的制定和调整，", "价格法律、法规的有关规定", "执行", .direct⟩
theorem rule_b298f7706940_35 (e : Evidence) :
    documented check_b298f7706940_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_b298f7706940_35.matter = .yes ∧
      e.identified check_b298f7706940_35.basis = .yes ∧ e.fits check_b298f7706940_35.matter check_b298f7706940_35.basis = .yes ∧
      condition check_b298f7706940_35.mode e = true ∧ e.performed check_b298f7706940_35.basis check_b298f7706940_35.action = .yes :=
  documented_iff check_b298f7706940_35 e
example : tests check_b298f7706940_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第八条（节选）　各级人民政府以及有关单位对爱国卫生运动中贡献突出的单位和个人按照国家和自治区有关规定给予表彰奖励。
转引依据与办理记录
-/
def check_ffdad61ffdf1_8 : Rule :=
  ⟨"各级人民政府以及有关单位对爱国卫生运动中贡献突出的单位和个人", "国家和自治区有关规定", "给予表彰奖励", .direct⟩
theorem rule_ffdad61ffdf1_8 (e : Evidence) :
    documented check_ffdad61ffdf1_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_ffdad61ffdf1_8.matter = .yes ∧
      e.identified check_ffdad61ffdf1_8.basis = .yes ∧ e.fits check_ffdad61ffdf1_8.matter check_ffdad61ffdf1_8.basis = .yes ∧
      condition check_ffdad61ffdf1_8.mode e = true ∧ e.performed check_ffdad61ffdf1_8.basis check_ffdad61ffdf1_8.action = .yes :=
  documented_iff check_ffdad61ffdf1_8 e
example : tests check_ffdad61ffdf1_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第三十三条（节选）　业主大会议事规则、管理规约、业主委员会委员发生变更的，业主委员会应当自变更之日起十五日内将变更后有关情况按照本条第一款的规定进行备案。
转引依据与办理记录
-/
def check_d2c63f5fc350_33 : Rule :=
  ⟨"业主大会议事规则、管理规约、业主委员会委员发生变更的，业主委员会应当自变更之日起十五日内将变更后有关情况", "本条第一款的规定", "进行备案", .direct⟩
theorem rule_d2c63f5fc350_33 (e : Evidence) :
    documented check_d2c63f5fc350_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_d2c63f5fc350_33.matter = .yes ∧
      e.identified check_d2c63f5fc350_33.basis = .yes ∧ e.fits check_d2c63f5fc350_33.matter check_d2c63f5fc350_33.basis = .yes ∧
      condition check_d2c63f5fc350_33.mode e = true ∧ e.performed check_d2c63f5fc350_33.basis check_d2c63f5fc350_33.action = .yes :=
  documented_iff check_d2c63f5fc350_33 e
example : tests check_d2c63f5fc350_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十四条（节选）　未达到成立业主大会条件，前期物业服务人退出的，建设单位应当按照选聘前期物业服务人的规定和物业买卖合同中物业服务方面相关约定，通过招投标重新选聘物业服务人，并报告物业所在地的县级人民政府住房城乡建设主管部门和街道办事处或者乡镇人民政府，同时在物业管理区域显著位置公告。
转引依据与办理记录
-/
def check_d2c63f5fc350_54 : Rule :=
  ⟨"未达到成立业主大会条件，前期物业服务人退出的，建设单位应当", "选聘前期物业服务人的规定和物业买卖合同中物业服务方面相关约定", "通过招投标重新选聘物业服务人，并报告物业所在地的县级人民政府住房城乡建设主管部门和街道办事处或者乡镇人民政府，同时在物业管理区域显著位置公告", .direct⟩
theorem rule_d2c63f5fc350_54 (e : Evidence) :
    documented check_d2c63f5fc350_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_d2c63f5fc350_54.matter = .yes ∧
      e.identified check_d2c63f5fc350_54.basis = .yes ∧ e.fits check_d2c63f5fc350_54.matter check_d2c63f5fc350_54.basis = .yes ∧
      condition check_d2c63f5fc350_54.mode e = true ∧ e.performed check_d2c63f5fc350_54.basis check_d2c63f5fc350_54.action = .yes :=
  documented_iff check_d2c63f5fc350_54 e
example : tests check_d2c63f5fc350_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十六条（节选）　在本自治区的外国公民、华侨和香港、澳门特别行政区居民以及台湾地区居民献血、用血的，参照本条例执行。
参照依据与可比性记录
-/
def check_7bc53df7de51_26 : Rule :=
  ⟨"在本自治区的外国公民、华侨和香港、澳门特别行政区居民以及台湾地区居民献血、用血的，", "本条例", "执行", .reference⟩
theorem rule_7bc53df7de51_26 (e : Evidence) :
    documented check_7bc53df7de51_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_7bc53df7de51_26.matter = .yes ∧
      e.identified check_7bc53df7de51_26.basis = .yes ∧ e.fits check_7bc53df7de51_26.matter check_7bc53df7de51_26.basis = .yes ∧
      condition check_7bc53df7de51_26.mode e = true ∧ e.performed check_7bc53df7de51_26.basis check_7bc53df7de51_26.action = .yes :=
  documented_iff check_7bc53df7de51_26 e
example : tests check_7bc53df7de51_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十五条（节选）　电信设施建设单位确需在公共机构所属建筑物以外的民用建筑物上附挂电信线路或者设置小型天线、通信基站等公用电信设施的，应当事先通知民用建筑物产权人或者使用人，并按照国家和自治区有关规定，向该民用建筑物产权人或者其他权利人支付使用费。
转引依据与办理记录
-/
def check_26eca55bd551_25 : Rule :=
  ⟨"电信设施建设单位确需在公共机构所属建筑物以外的民用建筑物上附挂电信线路或者设置小型天线、通信基站等公用电信设施的，应当事先通知民用建筑物产权人或者使用人，并", "国家和自治区有关规定", "向该民用建筑物产权人或者其他权利人支付使用费", .direct⟩
theorem rule_26eca55bd551_25 (e : Evidence) :
    documented check_26eca55bd551_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_26eca55bd551_25.matter = .yes ∧
      e.identified check_26eca55bd551_25.basis = .yes ∧ e.fits check_26eca55bd551_25.matter check_26eca55bd551_25.basis = .yes ∧
      condition check_26eca55bd551_25.mode e = true ∧ e.performed check_26eca55bd551_25.basis check_26eca55bd551_25.action = .yes :=
  documented_iff check_26eca55bd551_25 e
example : tests check_26eca55bd551_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二十一条（节选）　电梯使用管理单位应当按照一梯一档的要求建立安全技术档案。
转引依据与办理记录
-/
def check_aa9480b84d91_21 : Rule :=
  ⟨"电梯使用管理单位应当", "一梯一档的要求", "建立安全技术档案", .direct⟩
theorem rule_aa9480b84d91_21 (e : Evidence) :
    documented check_aa9480b84d91_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa9480b84d91_21.matter = .yes ∧
      e.identified check_aa9480b84d91_21.basis = .yes ∧ e.fits check_aa9480b84d91_21.matter check_aa9480b84d91_21.basis = .yes ∧
      condition check_aa9480b84d91_21.mode e = true ∧ e.performed check_aa9480b84d91_21.basis check_aa9480b84d91_21.action = .yes :=
  documented_iff check_aa9480b84d91_21 e
example : tests check_aa9480b84d91_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第五条（节选）　依法取得的探矿权、采矿权可以按照有关法律、行政法规和本条例的规定转让。
转引依据与办理记录
-/
def check_965f39e06827_5 : Rule :=
  ⟨"依法取得的探矿权、采矿权可以", "有关法律、行政法规和本条例的规定", "转让", .direct⟩
theorem rule_965f39e06827_5 (e : Evidence) :
    documented check_965f39e06827_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_965f39e06827_5.matter = .yes ∧
      e.identified check_965f39e06827_5.basis = .yes ∧ e.fits check_965f39e06827_5.matter check_965f39e06827_5.basis = .yes ∧
      condition check_965f39e06827_5.mode e = true ∧ e.performed check_965f39e06827_5.basis check_965f39e06827_5.action = .yes :=
  documented_iff check_965f39e06827_5 e
example : tests check_965f39e06827_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十二条（节选）　勘查许可证的申报、审批、核发和变更、注销登记，依照国务院《矿产资源勘查区块登记管理办法》办理。
转引依据与办理记录
-/
def check_965f39e06827_12 : Rule :=
  ⟨"勘查许可证的申报、审批、核发和变更、注销登记，", "国务院《矿产资源勘查区块登记管理办法》", "办理", .direct⟩
theorem rule_965f39e06827_12 (e : Evidence) :
    documented check_965f39e06827_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_965f39e06827_12.matter = .yes ∧
      e.identified check_965f39e06827_12.basis = .yes ∧ e.fits check_965f39e06827_12.matter check_965f39e06827_12.basis = .yes ∧
      condition check_965f39e06827_12.mode e = true ∧ e.performed check_965f39e06827_12.basis check_965f39e06827_12.action = .yes :=
  documented_iff check_965f39e06827_12 e
example : tests check_965f39e06827_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十七条（节选）　探矿权人应当按照国务院有关规定向自治区地质矿产主管部门汇交勘查报告和其他有价值的勘查资料，填报矿产储量登记统计资料。
转引依据与办理记录
-/
def check_965f39e06827_17 : Rule :=
  ⟨"探矿权人应当", "国务院有关规定", "向自治区地质矿产主管部门汇交勘查报告和其他有价值的勘查资料，填报矿产储量登记统计资料", .direct⟩
theorem rule_965f39e06827_17 (e : Evidence) :
    documented check_965f39e06827_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_965f39e06827_17.matter = .yes ∧
      e.identified check_965f39e06827_17.basis = .yes ∧ e.fits check_965f39e06827_17.matter check_965f39e06827_17.basis = .yes ∧
      condition check_965f39e06827_17.mode e = true ∧ e.performed check_965f39e06827_17.basis check_965f39e06827_17.action = .yes :=
  documented_iff check_965f39e06827_17 e
example : tests check_965f39e06827_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十四条（节选）　转让探矿权、采矿权，必须依照国务院《探矿权采矿权转让管理办法》规定的条件和程序办理。
转引依据与办理记录
-/
def check_965f39e06827_34 : Rule :=
  ⟨"转让探矿权、采矿权，必须", "国务院《探矿权采矿权转让管理办法》规定的条件和程序", "办理", .direct⟩
theorem rule_965f39e06827_34 (e : Evidence) :
    documented check_965f39e06827_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_965f39e06827_34.matter = .yes ∧
      e.identified check_965f39e06827_34.basis = .yes ∧ e.fits check_965f39e06827_34.matter check_965f39e06827_34.basis = .yes ∧
      condition check_965f39e06827_34.mode e = true ∧ e.performed check_965f39e06827_34.basis check_965f39e06827_34.action = .yes :=
  documented_iff check_965f39e06827_34 e
example : tests check_965f39e06827_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十条（节选）　信用主体被认定为失信主体，应当给予失信惩戒的，由国家机关以及法律、法规授权的具有管理公共事务职能的组织依照本条例规定的程序实施。
转引依据与办理记录
-/
def check_c7b050c547da_40 : Rule :=
  ⟨"信用主体被认定为失信主体，应当给予失信惩戒的，由国家机关以及法律、法规授权的具有管理公共事务职能的组织", "本条例规定的程序", "实施", .direct⟩
theorem rule_c7b050c547da_40 (e : Evidence) :
    documented check_c7b050c547da_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_c7b050c547da_40.matter = .yes ∧
      e.identified check_c7b050c547da_40.basis = .yes ∧ e.fits check_c7b050c547da_40.matter check_c7b050c547da_40.basis = .yes ∧
      condition check_c7b050c547da_40.mode e = true ∧ e.performed check_c7b050c547da_40.basis check_c7b050c547da_40.action = .yes :=
  documented_iff check_c7b050c547da_40 e
example : tests check_c7b050c547da_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十九条（节选）　对公众开放的科普基地、科技馆、自然博物馆等科普场馆和举办科普活动的门票收入，按照国家和自治区有关规定，享受税收优惠待遇。
转引依据与办理记录
-/
def check_a2780e125de7_19 : Rule :=
  ⟨"对公众开放的科普基地、科技馆、自然博物馆等科普场馆和举办科普活动的门票收入，", "国家和自治区有关规定", "享受税收优惠待遇", .direct⟩
theorem rule_a2780e125de7_19 (e : Evidence) :
    documented check_a2780e125de7_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_a2780e125de7_19.matter = .yes ∧
      e.identified check_a2780e125de7_19.basis = .yes ∧ e.fits check_a2780e125de7_19.matter check_a2780e125de7_19.basis = .yes ∧
      condition check_a2780e125de7_19.mode e = true ∧ e.performed check_a2780e125de7_19.basis check_a2780e125de7_19.action = .yes :=
  documented_iff check_a2780e125de7_19 e
example : tests check_a2780e125de7_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十五条（节选）　引进人才产生显著经济社会效益的，按照有关规定给予政策和资金支持。
转引依据与办理记录
-/
def check_54b7a84fb807_35 : Rule :=
  ⟨"引进人才产生显著经济社会效益的，", "有关规定", "给予政策和资金支持", .direct⟩
theorem rule_54b7a84fb807_35 (e : Evidence) :
    documented check_54b7a84fb807_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_54b7a84fb807_35.matter = .yes ∧
      e.identified check_54b7a84fb807_35.basis = .yes ∧ e.fits check_54b7a84fb807_35.matter check_54b7a84fb807_35.basis = .yes ∧
      condition check_54b7a84fb807_35.mode e = true ∧ e.performed check_54b7a84fb807_35.basis check_54b7a84fb807_35.action = .yes :=
  documented_iff check_54b7a84fb807_35 e
example : tests check_54b7a84fb807_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第四十条（节选）　依法由税务机关负责征收的社会保险费以及各类非税收入，其征收的保障工作参照本条例有关规定执行。
参照依据与可比性记录
-/
def check_7fee84fa050b_40 : Rule :=
  ⟨"依法由税务机关负责征收的社会保险费以及各类非税收入，其征收的保障工作", "本条例有关规定", "执行", .reference⟩
theorem rule_7fee84fa050b_40 (e : Evidence) :
    documented check_7fee84fa050b_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_7fee84fa050b_40.matter = .yes ∧
      e.identified check_7fee84fa050b_40.basis = .yes ∧ e.fits check_7fee84fa050b_40.matter check_7fee84fa050b_40.basis = .yes ∧
      condition check_7fee84fa050b_40.mode e = true ∧ e.performed check_7fee84fa050b_40.basis check_7fee84fa050b_40.action = .yes :=
  documented_iff check_7fee84fa050b_40 e
example : tests check_7fee84fa050b_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第七条（节选）　对在精神卫生工作中作出突出贡献的组织、个人，按照国家和自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_84890e31113d_7 : Rule :=
  ⟨"对在精神卫生工作中作出突出贡献的组织、个人，", "国家和自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_84890e31113d_7 (e : Evidence) :
    documented check_84890e31113d_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_84890e31113d_7.matter = .yes ∧
      e.identified check_84890e31113d_7.basis = .yes ∧ e.fits check_84890e31113d_7.matter check_84890e31113d_7.basis = .yes ∧
      condition check_84890e31113d_7.mode e = true ∧ e.performed check_84890e31113d_7.basis check_84890e31113d_7.action = .yes :=
  documented_iff check_84890e31113d_7 e
example : tests check_84890e31113d_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十四条（节选）　确需修改、调整的，应当按照规划编制程序办理。
转引依据与办理记录
-/
def check_22f85990662f_14 : Rule :=
  ⟨"确需修改、调整的，应当", "规划编制程序", "办理", .direct⟩
theorem rule_22f85990662f_14 (e : Evidence) :
    documented check_22f85990662f_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_22f85990662f_14.matter = .yes ∧
      e.identified check_22f85990662f_14.basis = .yes ∧ e.fits check_22f85990662f_14.matter check_22f85990662f_14.basis = .yes ∧
      condition check_22f85990662f_14.mode e = true ∧ e.performed check_22f85990662f_14.basis check_22f85990662f_14.action = .yes :=
  documented_iff check_22f85990662f_14 e
example : tests check_22f85990662f_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十四条（节选）　对新发现的红色资源，依照本条例第十三条的规定，及时列入名录并予以公布。
转引依据与办理记录
-/
def check_0e52eec342f2_14 : Rule :=
  ⟨"对新发现的红色资源，", "本条例第十三条的规定", "及时列入名录并予以公布", .direct⟩
theorem rule_0e52eec342f2_14 (e : Evidence) :
    documented check_0e52eec342f2_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e52eec342f2_14.matter = .yes ∧
      e.identified check_0e52eec342f2_14.basis = .yes ∧ e.fits check_0e52eec342f2_14.matter check_0e52eec342f2_14.basis = .yes ∧
      condition check_0e52eec342f2_14.mode e = true ∧ e.performed check_0e52eec342f2_14.basis check_0e52eec342f2_14.action = .yes :=
  documented_iff check_0e52eec342f2_14 e
example : tests check_0e52eec342f2_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第五十四条（节选）　对在红色资源保护传承工作中做出显著成绩的单位和个人，按照国家和本自治区有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_0e52eec342f2_54 : Rule :=
  ⟨"对在红色资源保护传承工作中做出显著成绩的单位和个人，", "国家和本自治区有关规定", "给予表彰、奖励", .direct⟩
theorem rule_0e52eec342f2_54 (e : Evidence) :
    documented check_0e52eec342f2_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e52eec342f2_54.matter = .yes ∧
      e.identified check_0e52eec342f2_54.basis = .yes ∧ e.fits check_0e52eec342f2_54.matter check_0e52eec342f2_54.basis = .yes ∧
      condition check_0e52eec342f2_54.mode e = true ∧ e.performed check_0e52eec342f2_54.basis check_0e52eec342f2_54.action = .yes :=
  documented_iff check_0e52eec342f2_54 e
example : tests check_0e52eec342f2_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十七条（节选）　新建、改建、扩建与航道有关的建筑物建成后，建设单位应当按照国家有关规定和技术要求设置航标，并承担相应费用。
转引依据与办理记录
-/
def check_d04208e346a6_17 : Rule :=
  ⟨"新建、改建、扩建与航道有关的建筑物建成后，建设单位应当", "国家有关规定和技术要求", "设置航标，并承担相应费用", .direct⟩
theorem rule_d04208e346a6_17 (e : Evidence) :
    documented check_d04208e346a6_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_d04208e346a6_17.matter = .yes ∧
      e.identified check_d04208e346a6_17.basis = .yes ∧ e.fits check_d04208e346a6_17.matter check_d04208e346a6_17.basis = .yes ∧
      condition check_d04208e346a6_17.mode e = true ∧ e.performed check_d04208e346a6_17.basis check_d04208e346a6_17.action = .yes :=
  documented_iff check_d04208e346a6_17 e
example : tests check_d04208e346a6_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十八条（节选）　蓖麻蚕、木薯蚕、柞蚕等蚕种的资源保护利用以及生产、经营和管理，参照本条例执行。
参照依据与可比性记录
-/
def check_8917d8171631_38 : Rule :=
  ⟨"蓖麻蚕、木薯蚕、柞蚕等蚕种的资源保护利用以及生产、经营和管理，", "本条例", "执行", .reference⟩
theorem rule_8917d8171631_38 (e : Evidence) :
    documented check_8917d8171631_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_8917d8171631_38.matter = .yes ∧
      e.identified check_8917d8171631_38.basis = .yes ∧ e.fits check_8917d8171631_38.matter check_8917d8171631_38.basis = .yes ∧
      condition check_8917d8171631_38.mode e = true ∧ e.performed check_8917d8171631_38.basis check_8917d8171631_38.action = .yes :=
  documented_iff check_8917d8171631_38 e
example : tests check_8917d8171631_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第三条（节选）　行政性收费是国家行政机关、司法机关和法律、法规授权的机构依据国家法律、法规行使其管理职能，向公民、法人和其他组织收取的费用。
转引依据与办理记录
-/
def check_78251c3ff5b0_3 : Rule :=
  ⟨"行政性收费是国家行政机关、司法机关和法律、法规授权的机构", "国家法律、法规", "行使其管理职能，向公民、法人和其他组织收取的费用", .direct⟩
theorem rule_78251c3ff5b0_3 (e : Evidence) :
    documented check_78251c3ff5b0_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_78251c3ff5b0_3.matter = .yes ∧
      e.identified check_78251c3ff5b0_3.basis = .yes ∧ e.fits check_78251c3ff5b0_3.matter check_78251c3ff5b0_3.basis = .yes ∧
      condition check_78251c3ff5b0_3.mode e = true ∧ e.performed check_78251c3ff5b0_3.basis check_78251c3ff5b0_3.action = .yes :=
  documented_iff check_78251c3ff5b0_3 e
example : tests check_78251c3ff5b0_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第五条（节选）　行政事业性收费的项目和标准必须依据法律、行政法规、地方性法规、国家价格和财政主管部门的行政规章、自治区人民政府的行政规章设置。
转引依据与办理记录
-/
def check_78251c3ff5b0_5 : Rule :=
  ⟨"行政事业性收费的项目和标准必须", "法律、行政法规、地方性法规、国家价格和财政主管部门的行政规章、自治区人民政府的行政规章", "设置", .direct⟩
theorem rule_78251c3ff5b0_5 (e : Evidence) :
    documented check_78251c3ff5b0_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_78251c3ff5b0_5.matter = .yes ∧
      e.identified check_78251c3ff5b0_5.basis = .yes ∧ e.fits check_78251c3ff5b0_5.matter check_78251c3ff5b0_5.basis = .yes ∧
      condition check_78251c3ff5b0_5.mode e = true ∧ e.performed check_78251c3ff5b0_5.basis check_78251c3ff5b0_5.action = .yes :=
  documented_iff check_78251c3ff5b0_5 e
example : tests check_78251c3ff5b0_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十二条（节选）　(二)文物的估价，参照国家有关规定计算。
参照依据与可比性记录
-/
def check_fb53560c8771_12 : Rule :=
  ⟨"(二)文物的估价，", "国家有关规定", "计算", .reference⟩
theorem rule_fb53560c8771_12 (e : Evidence) :
    documented check_fb53560c8771_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_fb53560c8771_12.matter = .yes ∧
      e.identified check_fb53560c8771_12.basis = .yes ∧ e.fits check_fb53560c8771_12.matter check_fb53560c8771_12.basis = .yes ∧
      condition check_fb53560c8771_12.mode e = true ∧ e.performed check_fb53560c8771_12.basis check_fb53560c8771_12.action = .yes :=
  documented_iff check_fb53560c8771_12 e
example : tests check_fb53560c8771_12 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第六条（节选）　变更经营主体、客运班线、经营场所等许可事项的，应当依照本条例第五条的规定办理有关变更手续。
转引依据与办理记录
-/
def check_80f6237fcd7d_6 : Rule :=
  ⟨"变更经营主体、客运班线、经营场所等许可事项的，应当", "本条例第五条的规定", "办理有关变更手续", .direct⟩
theorem rule_80f6237fcd7d_6 (e : Evidence) :
    documented check_80f6237fcd7d_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_80f6237fcd7d_6.matter = .yes ∧
      e.identified check_80f6237fcd7d_6.basis = .yes ∧ e.fits check_80f6237fcd7d_6.matter check_80f6237fcd7d_6.basis = .yes ∧
      condition check_80f6237fcd7d_6.mode e = true ∧ e.performed check_80f6237fcd7d_6.basis check_80f6237fcd7d_6.action = .yes :=
  documented_iff check_80f6237fcd7d_6 e
example : tests check_80f6237fcd7d_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十八条（节选）　市、县人民政府准许在当地使用摩托车、非机动车从事客运的，由市、县人民政府参照本条例的有关规定制定具体管理办法。
参照依据与可比性记录
-/
def check_80f6237fcd7d_38 : Rule :=
  ⟨"市、县人民政府准许在当地使用摩托车、非机动车从事客运的，由市、县人民政府", "本条例的有关规定", "制定具体管理办法", .reference⟩
theorem rule_80f6237fcd7d_38 (e : Evidence) :
    documented check_80f6237fcd7d_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_80f6237fcd7d_38.matter = .yes ∧
      e.identified check_80f6237fcd7d_38.basis = .yes ∧ e.fits check_80f6237fcd7d_38.matter check_80f6237fcd7d_38.basis = .yes ∧
      condition check_80f6237fcd7d_38.mode e = true ∧ e.performed check_80f6237fcd7d_38.basis check_80f6237fcd7d_38.action = .yes :=
  documented_iff check_80f6237fcd7d_38 e
example : tests check_80f6237fcd7d_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二条（节选）　进出境国际邮政业务和港澳台地区邮政业务，按照国家有关法律、法规规定执行。
转引依据与办理记录
-/
def check_395b168e7eb3_2 : Rule :=
  ⟨"进出境国际邮政业务和港澳台地区邮政业务，", "国家有关法律、法规规定", "执行", .direct⟩
theorem rule_395b168e7eb3_2 (e : Evidence) :
    documented check_395b168e7eb3_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_395b168e7eb3_2.matter = .yes ∧
      e.identified check_395b168e7eb3_2.basis = .yes ∧ e.fits check_395b168e7eb3_2.matter check_395b168e7eb3_2.basis = .yes ∧
      condition check_395b168e7eb3_2.mode e = true ∧ e.performed check_395b168e7eb3_2.basis check_395b168e7eb3_2.action = .yes :=
  documented_iff check_395b168e7eb3_2 e
example : tests check_395b168e7eb3_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十一条（节选）　新建、改建、扩建城镇居民住宅区、住宅楼，建设单位应当在地面层便于投递的位置，按照国家标准设置与住宅套数相当的信报箱。
转引依据与办理记录
-/
def check_395b168e7eb3_11 : Rule :=
  ⟨"新建、改建、扩建城镇居民住宅区、住宅楼，建设单位应当在地面层便于投递的位置，", "国家标准", "设置与住宅套数相当的信报箱", .direct⟩
theorem rule_395b168e7eb3_11 (e : Evidence) :
    documented check_395b168e7eb3_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_395b168e7eb3_11.matter = .yes ∧
      e.identified check_395b168e7eb3_11.basis = .yes ∧ e.fits check_395b168e7eb3_11.matter check_395b168e7eb3_11.basis = .yes ∧
      condition check_395b168e7eb3_11.mode e = true ∧ e.performed check_395b168e7eb3_11.basis check_395b168e7eb3_11.action = .yes :=
  documented_iff check_395b168e7eb3_11 e
example : tests check_395b168e7eb3_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十二条（节选）　邮政企业提供邮政普遍服务和特殊服务业务所得的收入，符合现行有关税收优惠规定的，税务机关应当按照国家和自治区有关规定给予税收优惠。
转引依据与办理记录
-/
def check_395b168e7eb3_22 : Rule :=
  ⟨"邮政企业提供邮政普遍服务和特殊服务业务所得的收入，符合现行有关税收优惠规定的，税务机关应当", "国家和自治区有关规定", "给予税收优惠", .direct⟩
theorem rule_395b168e7eb3_22 (e : Evidence) :
    documented check_395b168e7eb3_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_395b168e7eb3_22.matter = .yes ∧
      e.identified check_395b168e7eb3_22.basis = .yes ∧ e.fits check_395b168e7eb3_22.matter check_395b168e7eb3_22.basis = .yes ∧
      condition check_395b168e7eb3_22.mode e = true ∧ e.performed check_395b168e7eb3_22.basis check_395b168e7eb3_22.action = .yes :=
  documented_iff check_395b168e7eb3_22 e
example : tests check_395b168e7eb3_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第六条（节选）　对维护铁路安全作出突出贡献的单位或者个人，按照国家有关规定给予表彰或者奖励。
转引依据与办理记录
-/
def check_2defe9659d0d_6 : Rule :=
  ⟨"对维护铁路安全作出突出贡献的单位或者个人，", "国家有关规定", "给予表彰或者奖励", .direct⟩
theorem rule_2defe9659d0d_6 (e : Evidence) :
    documented check_2defe9659d0d_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_2defe9659d0d_6.matter = .yes ∧
      e.identified check_2defe9659d0d_6.basis = .yes ∧ e.fits check_2defe9659d0d_6.matter check_2defe9659d0d_6.basis = .yes ∧
      condition check_2defe9659d0d_6.mode e = true ∧ e.performed check_2defe9659d0d_6.basis check_2defe9659d0d_6.action = .yes :=
  documented_iff check_2defe9659d0d_6 e
example : tests check_2defe9659d0d_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五十八条（节选）　专用铁路、铁路专用线的安全管理参照本条例的规定执行。
参照依据与可比性记录
-/
def check_2defe9659d0d_58 : Rule :=
  ⟨"专用铁路、铁路专用线的安全管理", "本条例的规定", "执行", .reference⟩
theorem rule_2defe9659d0d_58 (e : Evidence) :
    documented check_2defe9659d0d_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_2defe9659d0d_58.matter = .yes ∧
      e.identified check_2defe9659d0d_58.basis = .yes ∧ e.fits check_2defe9659d0d_58.matter check_2defe9659d0d_58.basis = .yes ∧
      condition check_2defe9659d0d_58.mode e = true ∧ e.performed check_2defe9659d0d_58.basis check_2defe9659d0d_58.action = .yes :=
  documented_iff check_2defe9659d0d_58 e
example : tests check_2defe9659d0d_58 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十三条（节选）　人民代表大会举行会议期间，县级以上人民代表大会财政经济委员会应当根据各代表团和有关专门委员会的审查意见，对总预算草案及上一年总预算执行情况作进一步审查，并向大会主席团提出审查结果报告。
转引依据与办理记录
-/
def check_716111822760_23 : Rule :=
  ⟨"人民代表大会举行会议期间，县级以上人民代表大会财政经济委员会应当", "各代表团和有关专门委员会的审查意见", "对总预算草案及上一年总预算执行情况作进一步审查，并向大会主席团提出审查结果报告", .direct⟩
theorem rule_716111822760_23 (e : Evidence) :
    documented check_716111822760_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_716111822760_23.matter = .yes ∧
      e.identified check_716111822760_23.basis = .yes ∧ e.fits check_716111822760_23.matter check_716111822760_23.basis = .yes ∧
      condition check_716111822760_23.mode e = true ∧ e.performed check_716111822760_23.basis check_716111822760_23.action = .yes :=
  documented_iff check_716111822760_23 e
example : tests check_716111822760_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第十五条（节选）　预防中小学生以外的未成年人溺水工作参照本规定执行。
参照依据与可比性记录
-/
def check_2ede376892dc_15 : Rule :=
  ⟨"预防中小学生以外的未成年人溺水工作", "本规定", "执行", .reference⟩
theorem rule_2ede376892dc_15 (e : Evidence) :
    documented check_2ede376892dc_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_2ede376892dc_15.matter = .yes ∧
      e.identified check_2ede376892dc_15.basis = .yes ∧ e.fits check_2ede376892dc_15.matter check_2ede376892dc_15.basis = .yes ∧
      condition check_2ede376892dc_15.mode e = true ∧ e.performed check_2ede376892dc_15.basis check_2ede376892dc_15.action = .yes :=
  documented_iff check_2ede376892dc_15 e
example : tests check_2ede376892dc_15 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十七条（节选）　涉及财政拨款、国有资产出资的，应当按照有关规定办理。
转引依据与办理记录
-/
def check_11b5f0992d8d_27 : Rule :=
  ⟨"涉及财政拨款、国有资产出资的，应当", "有关规定", "办理", .direct⟩
theorem rule_11b5f0992d8d_27 (e : Evidence) :
    documented check_11b5f0992d8d_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_11b5f0992d8d_27.matter = .yes ∧
      e.identified check_11b5f0992d8d_27.basis = .yes ∧ e.fits check_11b5f0992d8d_27.matter check_11b5f0992d8d_27.basis = .yes ∧
      condition check_11b5f0992d8d_27.mode e = true ∧ e.performed check_11b5f0992d8d_27.basis check_11b5f0992d8d_27.action = .yes :=
  documented_iff check_11b5f0992d8d_27 e
example : tests check_11b5f0992d8d_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十九条（节选）　高新区外经国家或者自治区科学技术行政部门认定的科技企业孵化器和大学科技园参照本条例有关规定执行。
参照依据与可比性记录
-/
def check_11b5f0992d8d_39 : Rule :=
  ⟨"高新区外经国家或者自治区科学技术行政部门认定的科技企业孵化器和大学科技园", "本条例有关规定", "执行", .reference⟩
theorem rule_11b5f0992d8d_39 (e : Evidence) :
    documented check_11b5f0992d8d_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_11b5f0992d8d_39.matter = .yes ∧
      e.identified check_11b5f0992d8d_39.basis = .yes ∧ e.fits check_11b5f0992d8d_39.matter check_11b5f0992d8d_39.basis = .yes ∧
      condition check_11b5f0992d8d_39.mode e = true ∧ e.performed check_11b5f0992d8d_39.basis check_11b5f0992d8d_39.action = .yes :=
  documented_iff check_11b5f0992d8d_39 e
example : tests check_11b5f0992d8d_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
