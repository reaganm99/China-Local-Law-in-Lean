import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十二条（节选）　违反本条例规定，政务部门及其工作人员未编制、更新政务数据目录的，或者未落实政务数据归集、共享、开放、安全保护责任的，由互联网信息主管部门责令限期改正；
限期指令核对
-/
def check_2523c83fab3b_52 : Rule := ⟨"违反本条例规定，政务部门及其工作人员未编制、更新政务数据目录的，或者未落实政务数据归集、共享、开放、安全保护责任的", "互联网信息主管部门", "", .deadline, "改正"⟩
theorem rule_2523c83fab3b_52 (e : Evidence) :
    review check_2523c83fab3b_52 e = .matched ↔ matched check_2523c83fab3b_52 e :=
  matched_iff check_2523c83fab3b_52 e
example : tests check_2523c83fab3b_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第五十一条（节选）　享受政府建设补贴的养老服务机构在规定期间内不再从事养老服务的，由民政部门责令改正；
责令事项核对
-/
def check_c1f051990a50_51 : Rule := ⟨"享受政府建设补贴的养老服务机构在规定期间内不再从事养老服务的", "民政部门", "", .unmarked, "改正"⟩
theorem rule_c1f051990a50_51 (e : Evidence) :
    review check_c1f051990a50_51 e = .matched ↔ matched check_c1f051990a50_51 e :=
  matched_iff check_c1f051990a50_51 e
example : tests check_c1f051990a50_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第二十八条（节选）　用人单位招用未取得国家规定应当取得职业资格证书人员从事该职业的，由劳动保障行政部门责令限期改正，
限期指令核对
-/
def check_fdd56c4e47df_28 : Rule := ⟨"用人单位招用未取得国家规定应当取得职业资格证书人员从事该职业的", "劳动保障行政部门", "", .deadline, "改正"⟩
theorem rule_fdd56c4e47df_28 (e : Evidence) :
    review check_fdd56c4e47df_28 e = .matched ↔ matched check_fdd56c4e47df_28 e :=
  matched_iff check_fdd56c4e47df_28 e
example : tests check_fdd56c4e47df_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十七条（节选）　违反本条例规定，医疗责任保险承保公司拖延赔付的，由保险监督管理机构责令改正，
责令事项核对
-/
def check_d66391822e46_37 : Rule := ⟨"违反本条例规定，医疗责任保险承保公司拖延赔付的", "保险监督管理机构", "", .unmarked, "改正"⟩
theorem rule_d66391822e46_37 (e : Evidence) :
    review check_d66391822e46_37 e = .matched ↔ matched check_d66391822e46_37 e :=
  matched_iff check_d66391822e46_37 e
example : tests check_d66391822e46_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七十三条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门责令停止建设；
责令事项核对
-/
def check_c2f1437f4504_73 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "城乡规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_c2f1437f4504_73 (e : Evidence) :
    review check_c2f1437f4504_73 e = .matched ↔ matched check_c2f1437f4504_73 e :=
  matched_iff check_c2f1437f4504_73 e
example : tests check_c2f1437f4504_73 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十二条（节选）　未按照建设工程规划许可的内容施工的，或者为违法建设项目施工的，由城乡规划主管部门责令停止施工，
责令事项核对
-/
def check_c2f1437f4504_82 : Rule := ⟨"未按照建设工程规划许可的内容施工的，或者为违法建设项目施工的", "城乡规划主管部门", "", .unmarked, "停止施工"⟩
theorem rule_c2f1437f4504_82 (e : Evidence) :
    review check_c2f1437f4504_82 e = .matched ↔ matched check_c2f1437f4504_82 e :=
  matched_iff check_c2f1437f4504_82 e
example : tests check_c2f1437f4504_82 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第五十条（节选）　违反本条例规定，建设单位在施工过程中发现文物或者疑似文物未保护现场或者未及时报告的，由所在地的区文化和旅游部门责令改正；
责令事项核对
-/
def check_3456a7933764_50 : Rule := ⟨"违反本条例规定，建设单位在施工过程中发现文物或者疑似文物未保护现场或者未及时报告的", "所在地的区文化和旅游部门", "", .unmarked, "改正"⟩
theorem rule_3456a7933764_50 (e : Evidence) :
    review check_3456a7933764_50 e = .matched ↔ matched check_3456a7933764_50 e :=
  matched_iff check_3456a7933764_50 e
example : tests check_3456a7933764_50 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四十一条（节选）　幼儿园违反本条例规定收取费用的，由市场监管部门、教育行政部门责令限期改正，
限期指令核对
-/
def check_14e681cbdce0_41 : Rule := ⟨"幼儿园违反本条例规定收取费用的", "市场监管部门、教育行政部门", "", .deadline, "改正"⟩
theorem rule_14e681cbdce0_41 (e : Evidence) :
    review check_14e681cbdce0_41 e = .matched ↔ matched check_14e681cbdce0_41 e :=
  matched_iff check_14e681cbdce0_41 e
example : tests check_14e681cbdce0_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第六十二条（节选）　违反本条例规定，宗教活动影响他人生产、生活的，由宗教事务部门和其他相关部门责令改正。
责令事项核对
-/
def check_8b3b780d39d7_62 : Rule := ⟨"违反本条例规定，宗教活动影响他人生产、生活的", "宗教事务部门和其他相关部门", "", .unmarked, "改正"⟩
theorem rule_8b3b780d39d7_62 (e : Evidence) :
    review check_8b3b780d39d7_62 e = .matched ↔ matched check_8b3b780d39d7_62 e :=
  matched_iff check_8b3b780d39d7_62 e
example : tests check_8b3b780d39d7_62 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第二十八条（节选）　违反本办法第十五条规定的，由监督检查部门责令停止违法行为，
责令事项核对
-/
def check_c0eb69eaf61a_28 : Rule := ⟨"违反本办法第十五条规定的", "监督检查部门", "", .unmarked, "停止违法行为"⟩
theorem rule_c0eb69eaf61a_28 (e : Evidence) :
    review check_c0eb69eaf61a_28 e = .matched ↔ matched check_c0eb69eaf61a_28 e :=
  matched_iff check_c0eb69eaf61a_28 e
example : tests check_c0eb69eaf61a_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第二十八条（节选）　客运出租汽车经营者违反本条例第十条、第十一条第一款、第十四条、第十六条、第十七条、第二十一条规定的，由交通运输管理部门责令限期改正，
限期指令核对
-/
def check_1dfc1a041c05_28 : Rule := ⟨"客运出租汽车经营者违反本条例第十条、第十一条第一款、第十四条、第十六条、第十七条、第二十一条规定的", "交通运输管理部门", "", .deadline, "改正"⟩
theorem rule_1dfc1a041c05_28 (e : Evidence) :
    review check_1dfc1a041c05_28 e = .matched ↔ matched check_1dfc1a041c05_28 e :=
  matched_iff check_1dfc1a041c05_28 e
example : tests check_1dfc1a041c05_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十八条（节选）　家庭教育指导机构、学校、幼儿园、婴幼儿照护服务机构、早期教育服务机构违反本条例规定，不履行或者不正确履行家庭教育指导服务职责的，由主管部门责令限期改正；
限期指令核对
-/
def check_c3fd5a83cc88_48 : Rule := ⟨"家庭教育指导机构、学校、幼儿园、婴幼儿照护服务机构、早期教育服务机构违反本条例规定，不履行或者不正确履行家庭教育指导服务职责的", "主管部门", "", .deadline, "改正"⟩
theorem rule_c3fd5a83cc88_48 (e : Evidence) :
    review check_c3fd5a83cc88_48 e = .matched ↔ matched check_c3fd5a83cc88_48 e :=
  matched_iff check_c3fd5a83cc88_48 e
example : tests check_c3fd5a83cc88_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十二条（节选）　用人单位违反本条例第十九条第二款规定，未办理就业登记手续，或者与劳动者终止、解除劳动关系未备案的，由人力社保部门责令限期改正；
限期指令核对
-/
def check_afe5a4bb5fd6_32 : Rule := ⟨"用人单位违反本条例第十九条第二款规定，未办理就业登记手续，或者与劳动者终止、解除劳动关系未备案的", "人力社保部门", "", .deadline, "改正"⟩
theorem rule_afe5a4bb5fd6_32 (e : Evidence) :
    review check_afe5a4bb5fd6_32 e = .matched ↔ matched check_afe5a4bb5fd6_32 e :=
  matched_iff check_afe5a4bb5fd6_32 e
example : tests check_afe5a4bb5fd6_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十四条（节选）　用人单位违反本条例第二十一条第二款规定，未办理外国人来华工作许可的，由市人力社保部门责令限期改正，
限期指令核对
-/
def check_afe5a4bb5fd6_34 : Rule := ⟨"用人单位违反本条例第二十一条第二款规定，未办理外国人来华工作许可的", "市人力社保部门", "", .deadline, "改正"⟩
theorem rule_afe5a4bb5fd6_34 (e : Evidence) :
    review check_afe5a4bb5fd6_34 e = .matched ↔ matched check_afe5a4bb5fd6_34 e :=
  matched_iff check_afe5a4bb5fd6_34 e
example : tests check_afe5a4bb5fd6_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第三十五条（节选）　从事劳务派遣业务的单位违反本条例第二十二条第一款规定，未在规定期限内备案的，由人力社保部门责令限期改正；
限期指令核对
-/
def check_afe5a4bb5fd6_35 : Rule := ⟨"从事劳务派遣业务的单位违反本条例第二十二条第一款规定，未在规定期限内备案的", "人力社保部门", "", .deadline, "改正"⟩
theorem rule_afe5a4bb5fd6_35 (e : Evidence) :
    review check_afe5a4bb5fd6_35 e = .matched ↔ matched check_afe5a4bb5fd6_35 e :=
  matched_iff check_afe5a4bb5fd6_35 e
example : tests check_afe5a4bb5fd6_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第四十二条（节选）　违反本条例第八条第二款规定，代建单位未取得相应资格或者不配备相应管理人员和专业技术人员的，由建设行政主管部门责令停止违法行为，
责令事项核对
-/
def check_11269947277d_42 : Rule := ⟨"违反本条例第八条第二款规定，代建单位未取得相应资格或者不配备相应管理人员和专业技术人员的", "建设行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_11269947277d_42 (e : Evidence) :
    review check_11269947277d_42 e = .matched ↔ matched check_11269947277d_42 e :=
  matched_iff check_11269947277d_42 e
example : tests check_11269947277d_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第四十五条（节选）　违反本条例第十一条、第十二条、第十三条、第十五条规定，违法分包的，由建设行政主管部门责令限期改正，
限期指令核对
-/
def check_11269947277d_45 : Rule := ⟨"违反本条例第十一条、第十二条、第十三条、第十五条规定，违法分包的", "建设行政主管部门", "", .deadline, "改正"⟩
theorem rule_11269947277d_45 (e : Evidence) :
    review check_11269947277d_45 e = .matched ↔ matched check_11269947277d_45 e :=
  matched_iff check_11269947277d_45 e
example : tests check_11269947277d_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第四十六条（节选）　违反本条例第十八条规定，建设单位未取得施工许可证擅自施工的，由建设行政主管部门责令停止施工，
责令事项核对
-/
def check_11269947277d_46 : Rule := ⟨"违反本条例第十八条规定，建设单位未取得施工许可证擅自施工的", "建设行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_11269947277d_46 (e : Evidence) :
    review check_11269947277d_46 e = .matched ↔ matched check_11269947277d_46 e :=
  matched_iff check_11269947277d_46 e
example : tests check_11269947277d_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第三十五条（节选）　房地产开发企业违反本条例第十八条规定的，由房地产交易行政主管部门责令改正，
责令事项核对
-/
def check_fd2c5a07b0f7_35 : Rule := ⟨"房地产开发企业违反本条例第十八条规定的", "房地产交易行政主管部门", "", .unmarked, "改正"⟩
theorem rule_fd2c5a07b0f7_35 (e : Evidence) :
    review check_fd2c5a07b0f7_35 e = .matched ↔ matched check_fd2c5a07b0f7_35 e :=
  matched_iff check_fd2c5a07b0f7_35 e
example : tests check_fd2c5a07b0f7_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文节选
第二十三条（节选）　违反本条例规定，餐饮场所、歌（舞）厅、公共浴室不设置吸烟室又不禁止吸烟的，由有关行政管理部门责令限期改正，
限期指令核对
-/
def check_50f9571e3ab5_23 : Rule := ⟨"违反本条例规定，餐饮场所、歌（舞）厅、公共浴室不设置吸烟室又不禁止吸烟的", "有关行政管理部门", "", .deadline, "改正"⟩
theorem rule_50f9571e3ab5_23 (e : Evidence) :
    review check_50f9571e3ab5_23 e = .matched ↔ matched check_50f9571e3ab5_23 e :=
  matched_iff check_50f9571e3ab5_23 e
example : tests check_50f9571e3ab5_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十四条（节选）　履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的，由有关部门责令改正；
责令事项核对
-/
def check_40bc20663135_24 : Rule := ⟨"履行公共服务职能的企业事业单位、社会组织及其工作人员，违反本规定，推诿、拒绝接受使用社会保障卡的", "有关部门", "", .unmarked, "改正"⟩
theorem rule_40bc20663135_24 (e : Evidence) :
    review check_40bc20663135_24 e = .matched ↔ matched check_40bc20663135_24 e :=
  matched_iff check_40bc20663135_24 e
example : tests check_40bc20663135_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第四十一条（节选）　违反本条例规定，机动车所有人或者使用人拆除、停用或者擅自改装污染控制装置的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_2f951d25b636_41 : Rule := ⟨"违反本条例规定，机动车所有人或者使用人拆除、停用或者擅自改装污染控制装置的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_2f951d25b636_41 (e : Evidence) :
    review check_2f951d25b636_41 e = .matched ↔ matched check_2f951d25b636_41 e :=
  matched_iff check_2f951d25b636_41 e
example : tests check_2f951d25b636_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第四十二条（节选）　违反本条例规定，重型柴油车、重型燃气车未按照国家和本市有关规定安装远程排放管理车载终端的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_2f951d25b636_42 : Rule := ⟨"违反本条例规定，重型柴油车、重型燃气车未按照国家和本市有关规定安装远程排放管理车载终端的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_2f951d25b636_42 (e : Evidence) :
    review check_2f951d25b636_42 e = .matched ↔ matched check_2f951d25b636_42 e :=
  matched_iff check_2f951d25b636_42 e
example : tests check_2f951d25b636_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第四十八条（节选）　违反本条例规定，以临时更换机动车污染控制装置等弄虚作假的方式通过机动车排放检验或者破坏机动车车载排放诊断系统的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_2f951d25b636_48 : Rule := ⟨"违反本条例规定，以临时更换机动车污染控制装置等弄虚作假的方式通过机动车排放检验或者破坏机动车车载排放诊断系统的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_2f951d25b636_48 (e : Evidence) :
    review check_2f951d25b636_48 e = .matched ↔ matched check_2f951d25b636_48 e :=
  matched_iff check_2f951d25b636_48 e
example : tests check_2f951d25b636_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第五十三条（节选）　物业服务企业未履行消防安全职责的，由乡镇人民政府、街道办事处责令限期改正；
限期指令核对
-/
def check_cc42897975d9_53 : Rule := ⟨"物业服务企业未履行消防安全职责的", "乡镇人民政府、街道办事处", "", .deadline, "改正"⟩
theorem rule_cc42897975d9_53 (e : Evidence) :
    review check_cc42897975d9_53 e = .matched ↔ matched check_cc42897975d9_53 e :=
  matched_iff check_cc42897975d9_53 e
example : tests check_cc42897975d9_53 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十九条（节选）　物业服务企业违反本条例规定，将一个物业管理区域内的物业管理项目全部委托给他人管理的，由区物业管理行政主管部门责令限期改正，
限期指令核对
-/
def check_d020bc3e5b24_69 : Rule := ⟨"物业服务企业违反本条例规定，将一个物业管理区域内的物业管理项目全部委托给他人管理的", "区物业管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_d020bc3e5b24_69 (e : Evidence) :
    review check_d020bc3e5b24_69 e = .matched ↔ matched check_d020bc3e5b24_69 e :=
  matched_iff check_d020bc3e5b24_69 e
example : tests check_d020bc3e5b24_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第七十九条（节选）　违反本条例规定，从事收集、贮存、利用、处置危险废物经营活动的单位未经批准贮存危险废物超过一年的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_bff3b40f8659_79 : Rule := ⟨"违反本条例规定，从事收集、贮存、利用、处置危险废物经营活动的单位未经批准贮存危险废物超过一年的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_bff3b40f8659_79 (e : Evidence) :
    review check_bff3b40f8659_79 e = .matched ↔ matched check_bff3b40f8659_79 e :=
  matched_iff check_bff3b40f8659_79 e
example : tests check_bff3b40f8659_79 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第六十四条（节选）　违反本条例规定，餐饮经营者主动向消费者提供一次性餐具的，由市场监管部门责令改正；
责令事项核对
-/
def check_97e8557f0368_64 : Rule := ⟨"违反本条例规定，餐饮经营者主动向消费者提供一次性餐具的", "市场监管部门", "", .unmarked, "改正"⟩
theorem rule_97e8557f0368_64 (e : Evidence) :
    review check_97e8557f0368_64 e = .matched ↔ matched check_97e8557f0368_64 e :=
  matched_iff check_97e8557f0368_64 e
example : tests check_97e8557f0368_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第三十三条（节选）　违反本条例规定，电力企业及其他电力设施所有人或者管理人不履行电力设施保护职责的，由电力主管部门责令改正；
责令事项核对
-/
def check_42d4e63e4bc2_33 : Rule := ⟨"违反本条例规定，电力企业及其他电力设施所有人或者管理人不履行电力设施保护职责的", "电力主管部门", "", .unmarked, "改正"⟩
theorem rule_42d4e63e4bc2_33 (e : Evidence) :
    review check_42d4e63e4bc2_33 e = .matched ↔ matched check_42d4e63e4bc2_33 e :=
  matched_iff check_42d4e63e4bc2_33 e
example : tests check_42d4e63e4bc2_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第四十二条（节选）　违反本条例第二十八条规定，在中心城区和区人民政府所在地人口密集地区从事活禽销售或者现场屠宰交易的，由畜牧兽医行政主管部门责令改正；
责令事项核对
-/
def check_51f6bbf57ecc_42 : Rule := ⟨"违反本条例第二十八条规定，在中心城区和区人民政府所在地人口密集地区从事活禽销售或者现场屠宰交易的", "畜牧兽医行政主管部门", "", .unmarked, "改正"⟩
theorem rule_51f6bbf57ecc_42 (e : Evidence) :
    review check_51f6bbf57ecc_42 e = .matched ↔ matched check_51f6bbf57ecc_42 e :=
  matched_iff check_51f6bbf57ecc_42 e
example : tests check_51f6bbf57ecc_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第三十六条（节选）　违反本条例第二十三条第二款规定，未取得采矿许可证进行开采活动，或者超越批准的采矿范围进行开采活动的，由地质矿产行政主管部门责令停止违法行为，
责令事项核对
-/
def check_f9fb3963a707_36 : Rule := ⟨"违反本条例第二十三条第二款规定，未取得采矿许可证进行开采活动，或者超越批准的采矿范围进行开采活动的", "地质矿产行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_f9fb3963a707_36 (e : Evidence) :
    review check_f9fb3963a707_36 e = .matched ↔ matched check_f9fb3963a707_36 e :=
  matched_iff check_f9fb3963a707_36 e
example : tests check_f9fb3963a707_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第三十八条（节选）　违反本条例第二十九条、第三十条规定，不办理采矿许可证变更或者注销手续的，由地质矿产主管部门责令改正；
责令事项核对
-/
def check_f9fb3963a707_38 : Rule := ⟨"违反本条例第二十九条、第三十条规定，不办理采矿许可证变更或者注销手续的", "地质矿产主管部门", "", .unmarked, "改正"⟩
theorem rule_f9fb3963a707_38 (e : Evidence) :
    review check_f9fb3963a707_38 e = .matched ↔ matched check_f9fb3963a707_38 e :=
  matched_iff check_f9fb3963a707_38 e
example : tests check_f9fb3963a707_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第三十九条（节选）　违反本条例规定，以粪便、动植物残体、垃圾、污泥等为原料生产的肥料产品，其无害化处理未达到国家及本市环境保护要求和卫生安全标准的，由有关部门责令限期改正；
限期指令核对
-/
def check_f226822ee1b4_39 : Rule := ⟨"违反本条例规定，以粪便、动植物残体、垃圾、污泥等为原料生产的肥料产品，其无害化处理未达到国家及本市环境保护要求和卫生安全标准的", "有关部门", "", .deadline, "改正"⟩
theorem rule_f226822ee1b4_39 (e : Evidence) :
    review check_f226822ee1b4_39 e = .matched ↔ matched check_f226822ee1b4_39 e :=
  matched_iff check_f226822ee1b4_39 e
example : tests check_f226822ee1b4_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第五十五条（节选）　违反本条例规定，已取得经营许可证的道路运输以及道路运输相关业务经营者，在经营期间内不具备与其经营业务相适应的条件的，由交通运输主管部门责令限期整改；
限期指令核对
-/
def check_b31ded5f9ff3_55 : Rule := ⟨"违反本条例规定，已取得经营许可证的道路运输以及道路运输相关业务经营者，在经营期间内不具备与其经营业务相适应的条件的", "交通运输主管部门", "", .deadline, "整改"⟩
theorem rule_b31ded5f9ff3_55 (e : Evidence) :
    review check_b31ded5f9ff3_55 e = .matched ↔ matched check_b31ded5f9ff3_55 e :=
  matched_iff check_b31ded5f9ff3_55 e
example : tests check_b31ded5f9ff3_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
