import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文
第四十九条　违反本条例第四十一条规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由农业农村主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54ab801a04754bf1974cd := inBand 50000 200000
theorem rule_ff8081819ff54ab801a04754bf1974cd (fen : Nat) :
    fine_ff8081819ff54ab801a04754bf1974cd fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a04754bf1974cd 49999, fine_ff8081819ff54ab801a04754bf1974cd 50000, fine_ff8081819ff54ab801a04754bf1974cd 200000, fine_ff8081819ff54ab801a04754bf1974cd 200001) =
    (false, true, true, false) := by decide

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文
第五十一条　违反本条例第十三条第二款、第十四条第三款规定，非法侵占南广河流域河道水域，或者违法利用、占用南广河干支流岸线的，由市人民政府、南广河流域县级人民政府水行政、自然资源等主管部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54a6401a04754e4d1338b := inBand 5000000 50000000
theorem rule_ff8081819ff54a6401a04754e4d1338b (fen : Nat) :
    fine_ff8081819ff54a6401a04754e4d1338b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a04754e4d1338b 4999999, fine_ff8081819ff54a6401a04754e4d1338b 5000000, fine_ff8081819ff54a6401a04754e4d1338b 50000000, fine_ff8081819ff54a6401a04754e4d1338b 50000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文
第四十一条　违反本条例第二十条规定，地下管线建设单位不履行相应职责的，由住房城乡建设主管部门责令限期改正，可以处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a0475508fc74d7 := inBand 2000000 5000000
theorem rule_ff8081819ff54ab801a0475508fc74d7 (fen : Nat) :
    fine_ff8081819ff54ab801a0475508fc74d7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0475508fc74d7 1999999, fine_ff8081819ff54ab801a0475508fc74d7 2000000, fine_ff8081819ff54ab801a0475508fc74d7 5000000, fine_ff8081819ff54ab801a0475508fc74d7 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文
第十七条　市、县级人民政府应当建立健全城镇绿化相关建设工程竣工验收联合监督机制，组织城镇绿化建设管理、自然资源等有关部门依法合规加强相关建设工程竣工验收的监督管理。
城镇绿化工程和建设项目附属绿化工程的建设单位应当自建设工程竣工验收合格之日起十五日内，将竣工验收资料报送城建档案部门备案。
期限余量 · 「自建设工程竣工验收合格之日起十五日内」
-/
def left_ff8081818c24df58018ca557bf22558e := remaining .day 15
theorem rule_ff8081818c24df58018ca557bf22558e (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ca557bf22558e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24df58018ca557bf22558e .day 14, left_ff8081818c24df58018ca557bf22558e .day 15, left_ff8081818c24df58018ca557bf22558e .day 16, left_ff8081818c24df58018ca557bf22558e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文
第四十三条　违反本条例规定，行人违反交通信号灯规则通行的，由公安机关交通管理部门责令改正，并处五元以上三十元以下罚款；经指出仍不改正的，处五十元罚款。
违反本条例规定，行人跨越道路隔离设施的，由公安机关交通管理部门处五十元罚款。
罚款区间 · 「五元以上三十元以下罚款」
-/
def fine_ff8081819ff54ab801a047547dc474c6 := inBand 500 3000
theorem rule_ff8081819ff54ab801a047547dc474c6 (fen : Nat) :
    fine_ff8081819ff54ab801a047547dc474c6 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2500 :=
  offset_iff 500 3000 fen (by decide)
example : (fine_ff8081819ff54ab801a047547dc474c6 499, fine_ff8081819ff54ab801a047547dc474c6 500, fine_ff8081819ff54ab801a047547dc474c6 3000, fine_ff8081819ff54ab801a047547dc474c6 3001) =
    (false, true, true, false) := by decide

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文
第二十九条　违反本条例第二十四条第四、五项规定，未明示相关收费信息或者超过标准收取停车泊位使用费的，由市场监督管理部门责令改正，没收违法所得，可以并处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8081818345fada01835a0a28e238d8 := inBand 200000 500000
theorem rule_ff8081818345fada01835a0a28e238d8 (fen : Nat) :
    fine_ff8081818345fada01835a0a28e238d8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818345fada01835a0a28e238d8 199999, fine_ff8081818345fada01835a0a28e238d8 200000, fine_ff8081818345fada01835a0a28e238d8 500000, fine_ff8081818345fada01835a0a28e238d8 500001) =
    (false, true, true, false) := by decide

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文
第四十四条　违反本条例第三十一条第七项规定，燃放烟花爆竹或者孔明灯的，由有权的行政机关责令改正，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a0475494ec74ca := inBand 10000 50000
theorem rule_ff8081819ff54ab801a0475494ec74ca (fen : Nat) :
    fine_ff8081819ff54ab801a0475494ec74ca fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a0475494ec74ca 9999, fine_ff8081819ff54ab801a0475494ec74ca 10000, fine_ff8081819ff54ab801a0475494ec74ca 50000, fine_ff8081819ff54ab801a0475494ec74ca 50001) =
    (false, true, true, false) := by decide

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文
第二十四条　违反本条例第二十一条第一款规定，海绵城市设施运行维护责任人未建立管理制度或者未履行巡查、维修、养护责任，造成海绵城市设施无法正常运行的，由住房城乡建设、水行政、城市管理等主管部门依照法定职责责令限期改正并给予警告；逾期未改正的，处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819aedd494019b2b85adfb3301 := inBand 500000 5000000
theorem rule_ff8081819aedd494019b2b85adfb3301 (fen : Nat) :
    fine_ff8081819aedd494019b2b85adfb3301 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819aedd494019b2b85adfb3301 499999, fine_ff8081819aedd494019b2b85adfb3301 500000, fine_ff8081819aedd494019b2b85adfb3301 5000000, fine_ff8081819aedd494019b2b85adfb3301 5000001) =
    (false, true, true, false) := by decide

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文
第三十四条　违反本条例第二十八条第二款的规定，未按照指定的线路行驶、未在划定的停车区域停放的，由翠屏山保护管理机构责令改正；拒不改正的，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a047541a9774b2 := inBand 2000 20000
theorem rule_ff8081819ff54ab801a047541a9774b2 (fen : Nat) :
    fine_ff8081819ff54ab801a047541a9774b2 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a047541a9774b2 1999, fine_ff8081819ff54ab801a047541a9774b2 2000, fine_ff8081819ff54ab801a047541a9774b2 20000, fine_ff8081819ff54ab801a047541a9774b2 20001) =
    (false, true, true, false) := by decide

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文
第四十六条　违反本条例第二十八条第五项规定，在游览线路及线路两侧堆放或者吊挂物品影响风景名胜区风貌的，由蜀南竹海风景名胜区管理机构责令改正或者限期清除；拒不改正或者清除的，可以处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54a6401a0475528d2338f := inBand 5000 20000
theorem rule_ff8081819ff54a6401a0475528d2338f (fen : Nat) :
    fine_ff8081819ff54a6401a0475528d2338f fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a0475528d2338f 4999, fine_ff8081819ff54a6401a0475528d2338f 5000, fine_ff8081819ff54a6401a0475528d2338f 20000, fine_ff8081819ff54a6401a0475528d2338f 20001) =
    (false, true, true, false) := by decide

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文
第二十九条　物业服务企业违反本条例第十三条规定的，由查处机关按照下列规定予以处罚：
（一）发现违法建设不及时报告的，处二千元以上一万元以下罚款；
（二）对经依法查处的违法建设，不制止违法建设施工设备或者原料材料进入物业服务区域的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818191d62db00191defb54091d95 := inBand 1000000 3000000
theorem rule_ff80818191d62db00191defb54091d95 (fen : Nat) :
    fine_ff80818191d62db00191defb54091d95 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818191d62db00191defb54091d95 999999, fine_ff80818191d62db00191defb54091d95 1000000, fine_ff80818191d62db00191defb54091d95 3000000, fine_ff80818191d62db00191defb54091d95 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
